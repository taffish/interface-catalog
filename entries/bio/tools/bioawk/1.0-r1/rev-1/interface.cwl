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
  "taffish:entryBasis": "The fixed App tag and Linux ARM64 release identify one TAFFISH package launcher and one public installed executable, bioawk. Read package help at #main and use #bioawk for field discovery and AWK data tasks.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bioawk",
    "name": "bioawk",
    "version": "1.0-r1",
    "command": "taf-bioawk"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "TAFFISH Bioawk launcher",
      "doc": "Use this entry for package help, the packaging version or generated command text. Choose #bioawk for data analysis and the interpreter version. The explicit native route is taf-bioawk bioawk. The alternative taf-bioawk -- forwards option-leading arguments to the default bioawk executable.",
      "baseCommand": [
        "taf-bioawk"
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
          "doc": "Purpose: Display the tagged packaging help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the packaging version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Request the installed TAFFISH identity.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Inspect the generated runner",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--compile"
          },
          "doc": "Purpose: Compile the default invocation without executing Bioawk.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --compile.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compile"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read package help, the package identity or generated shell text in capture.stdout.",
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
          "doc": "Read package help, the package identity or generated shell text in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for launcher or compilation diagnostics."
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
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md"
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
                "input": "compile"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read package help",
            "doc": "Display the tagged packaging help. The tagged help is in capture.stdout.",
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
                "doc": "Display the tagged packaging help. The tagged help is in capture.stdout.",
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
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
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
                          "input": "compile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-help/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Request the installed TAFFISH identity. Find bioawk 1.0-r1 in capture.stdout.",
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
                "doc": "Request the installed TAFFISH identity. Find bioawk 1.0-r1 in capture.stdout.",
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
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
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
                          "input": "compile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the generated runner",
            "doc": "Compile the default invocation without executing Bioawk. The generated shell runner is in capture.stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "compile"
              }
            ],
            "common": [
              {
                "input": "compile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compile the default invocation without executing Bioawk. The generated shell runner is in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "compile"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compile",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "compile"
                      },
                      "value": true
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/compile-default/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-compile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/compile-default/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read package help, the package identity or generated shell text in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for launcher or compilation diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Read package help",
            "doc": "The tagged help is in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-help/stdout.txt"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the packaging version",
            "doc": "Find bioawk 1.0-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/wrapper-version/stdout.txt"
            ]
          },
          {
            "key": "query-compile",
            "label": "Inspect the generated runner",
            "doc": "The generated shell runner is in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/launcher-01/compile-default/stdout.txt"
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
      "id": "#bioawk",
      "class": "CommandLineTool",
      "label": "Run Bioawk on structured or ordinary text",
      "doc": "Use a small trusted AWK source file and select a reader for the input. The examples include actual scripts and artificial records. First-time users can list predefined field names, choose an input format, then choose named files or a finite external pipe. Use the wrapper's --help for package usage. The native --help exits 2 with a missing-program diagnostic; invoking the native tool without arguments prints usage on stderr and exits 1.",
      "baseCommand": [
        "taf-bioawk",
        "bioawk"
      ],
      "inputs": [
        {
          "id": "version",
          "label": "Read the interpreter version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the BWK engine version.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-version"
          }
        },
        {
          "id": "restricted",
          "label": "Use BWK restricted mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-safe"
          },
          "doc": "Purpose: Enable the interpreter's restricted mode for a trusted program.\nValue: A switch taking no value.\nIf omitted: Ordinary BWK program features are available.\nConditions: This release omits ENVIRON initialization in this mode. This flag alone does not isolate arbitrary code.\nExample: Enable -safe for the supplied ordinary table printer.",
          "taffish:cli": {
            "origin": "local",
            "short": "-safe"
          }
        },
        {
          "id": "copy_headers",
          "label": "Copy format headers to stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-H"
          },
          "doc": "Purpose: Preserve original SAM headers or leading # lines recognized by the selected BED, GFF or VCF reader.\nValue: A switch taking no value.\nIf omitted: The reader consumes those headers without passing them to the data action.\nConditions: Each recognized header is copied when encountered and contributes to NR and FNR. A later comment or the header of another file can follow processed records. hdr-mode column names are handled separately.\nExample: Enable -H with the supplied mapped-record SAM program.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "tabs",
          "label": "Use tab input and output separators",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-t"
          },
          "doc": "Purpose: Set AWK's FS and OFS to a literal tab.\nValue: A switch taking no value.\nIf omitted: Ordinary text uses AWK's whitespace splitting and space output. The biological modes have their own record readers.\nConditions: Use with tabular header mode or ordinary tabular output. A script may set separators itself.\nExample: Enable -t for head.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "format",
          "label": "Select input format or list named fields",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fastx",
                "sam",
                "vcf",
                "bed",
                "gff",
                "hdr",
                "header",
                "help"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-c"
          },
          "doc": "Purpose: Choose the release reader that matches the input, or request its field-name listing.\nValue: Choose fastx, sam, vcf, bed, gff, hdr, header or help. hdr and header are equivalent.\nIf omitted: Ordinary BWK text input applies and gzip decoding is unavailable.\nConditions: fastx reads FASTA or FASTQ. Supply text SAM/VCF/GFF/BED for the corresponding readers. In header mode give one nonempty, whitespace-free column label per input field on the first line. help consumes no records.\nExample: Use gff with annotations.gff, or select help alone for the five predefined maps.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "separator",
          "label": "Set the input field separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-F",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the plain-text AWK FS while leaving the output separator under program control.\nValue: One separator string or AWK field-splitting expression. A lone t means tab in this release.\nIf omitted: Ordinary AWK splits on whitespace unless the program or -t changes FS.\nConditions: This form illustrates simple delimited text. Quoted CSV requires separate parsing.\nExample: Use , to read plain.csv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "variable",
          "label": "Set a variable before BEGIN",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-v",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Initialize a named AWK variable before the first BEGIN action.\nValue: One name=value argument; the name must be a valid AWK variable.\nIf omitted: The script uses its own initial value or AWK's uninitialized value.\nConditions: Choose a name expected by your program. Redirection via an assigned path may replace files.\nExample: Use factor=3 with scaled.awk, or out=report.tsv with write.awk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "next_variable",
          "label": "Apply a second early assignment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-v",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply a second name=value before BEGIN, after the first assignment.\nValue: One complete name=value argument for the second -v.\nIf omitted: Only the first assignment is applied.\nConditions: Requires the first -v in this ordered form. A repeated name takes its last assigned value.\nExample: Set factor=2 first, then factor=3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "program",
          "label": "Read trusted program source from a file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load and execute an AWK program from a readable local text file.\nValue: One File containing complete AWK source.\nIf omitted: To read program source from stdin choose that task. An ordinary data-reading task needs a program.\nConditions: Pass programs as files through this wrapper. Package help documents limitations of inline programs with shell-sensitive characters. Check the literal path as received by bioawk. A direct -f gt.awk tried to open g.awk in this release. For a local relative filename use ./gt.awk or a tested program filename such as genotype.awk. The same parser handles each -f.\nExample: Use generic.awk containing {print FNR,$1,$2}.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "next_program",
          "label": "Append a second AWK source file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 18,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load a second trusted program in source order.\nValue: One readable AWK program File.\nIf omitted: Only the first program is used.\nConditions: Requires the first named program in this form. End each source file with a newline. The interpreter concatenates their text without inserting separators, so a trailing comment can consume the next program's first line. The filename parser checks the entire token passed after each -f. In a direct invocation use ./gt.awk or genotype.awk; bare gt.awk tried to open g.awk.\nExample: Use prefix.awk followed by generic.awk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "program_stdin",
          "label": "Read program source from stdin",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the interpreter to consume its single stdin channel as AWK program text.\nValue: The literal dash (-) after -f and an externally supplied finite stream.\nIf omitted: The program must then come from a named program file in the data tasks.\nConditions: Use named data files in this task. Do not also feed data through that same stream.\nExample: Use - as the program selector and pipe the bytes of generic.awk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "at_file",
          "label": "Assign at the first data file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Apply a positional AWK assignment once input processing reaches the first file.\nValue: One name=value argument placed after the program and before the data files.\nIf omitted: No positional assignment takes effect.\nConditions: BEGIN runs before this assignment. Use an early -v when BEGIN must see a value.\nExample: Use factor=3 before plain.tsv."
        },
        {
          "id": "data_stdin",
          "label": "Read data at a literal dash operand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select stdin explicitly in the position normally occupied by a data path.\nValue: The literal dash (-) and a finite stream in the expected data format.\nIf omitted: Without named files, a program containing a data action also reads stdin implicitly.\nConditions: Give a named program; the single input stream cannot supply both the program and record data.\nExample: Use - with generic.awk and pipe plain.tsv."
        },
        {
          "id": "files",
          "label": "Read named data files in order",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply record data in the format selected for the task.\nValue: One or more readable Files in the listed order. The multiple-file examples require at least two.\nIf omitted: A data-reading program reads stdin if no data operand is given. A BEGIN-only program can finish without data.\nConditions: Pass plain text for ordinary AWK. Named biological modes can read gzip. The hdr mapping comes from the first line across the input files.\nExample: Use reads.fa and part.fa to obtain three consecutive FASTA records."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The AWK program controls stdout. Read its record output in capture.stdout. A program that redirects all output can leave it empty. The format-name query writes its listing to stdout and returns exit 1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "named_reports",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected text reports",
          "doc": "Collect visible .tsv and .txt outputs in the current job directory and its immediate visible subdirectories. A program controls its destinations. Staged input files and capture.stdout are separate.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Use the direct launcher or a consumer which connects the process stdin. This CWL tool declares no executable stdin binding. Piping into plain cwltool does not convey data to the child process. Some tasks consume finite data through stdin. The -f - task instead consumes trusted program source and reads named data. File-input and BEGIN-only tasks leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The AWK program controls stdout. Read its record output in capture.stdout. A program that redirects all output can leave it empty. The format-name query writes its listing to stdout and returns exit 1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for syntax, missing input and bad-assignment diagnostics. The tested missing file and malformed -v assignment exit 2. A failing CWL job may retain output only in its work directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Inline AWK, parser debugging (-d), additional programs or assignments beyond the two typed occurrences, interleaving file and stdin operands, and complex AWK programs with external commands or inputs opened by the script are outside these forms. The native -version spelling is accepted. The release parser can misread some separate -f paths whose second character is t or H. A bare gt.awk failed; check the actual staged path. The tagged wrapper received staged /private/tmp/ paths on macOS. The bounded offline adapter verified their bytes and passed their basenames into the ARM64 release. Other native path spellings require their own check. Use explicit zero-data or finite-stream tasks to distinguish the two roles of stdin."
        ],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Fixed Linux ARM64 reader, ordinary and gzip file/stream pairs, trusted program source, field numbering, output bytes and expected error exits on artificial fixtures."
          ],
          "evidence": "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/observations.json"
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
              },
              {
                "input": "restricted"
              },
              {
                "input": "copy_headers"
              },
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "separator"
              },
              {
                "input": "variable"
              },
              {
                "input": "next_variable"
              },
              {
                "input": "program"
              },
              {
                "input": "next_program"
              },
              {
                "input": "program_stdin"
              },
              {
                "input": "at_file"
              },
              {
                "input": "data_stdin"
              },
              {
                "input": "files"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "next-program-requires-first",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "program"
              }
            },
            "doc": "Supply the first argument before using its second occurrence in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "next_program"
              }
            }
          },
          {
            "key": "next-variable-requires-first",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "variable"
              }
            },
            "doc": "Supply the first argument before using its second occurrence in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "next_variable"
              }
            }
          },
          {
            "key": "program-stdin-literal",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "program_stdin"
              },
              "value": "-"
            },
            "doc": "The stdin selector uses the literal dash.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "program_stdin"
              }
            }
          },
          {
            "key": "data-stdin-literal",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "data_stdin"
              },
              "value": "-"
            },
            "doc": "The stdin selector uses the literal dash.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "data_stdin"
              }
            }
          },
          {
            "key": "one-program-source",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "program"
                }
              }
            },
            "doc": "Select either a named primary program or the single program stream.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "program_stdin"
              }
            }
          },
          {
            "key": "separate-stream-roles",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "data_stdin"
                }
              }
            },
            "doc": "One stdin channel can supply the program or the data for these forms.",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "program_stdin"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "version",
            "label": "Read the interpreter version",
            "doc": "Print the BWK engine version. capture.stdout contains awk version 20110810. Use the package launcher to read 1.0-r1.",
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
                "doc": "Print the BWK engine version. capture.stdout contains awk version 20110810. Use the package launcher to read 1.0-r1.",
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
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/version/stdout.txt"
                ]
              }
            ],
            "results": [
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/version/stdout.txt"
            ]
          },
          {
            "key": "format-list",
            "label": "List predefined field names",
            "doc": "Select help as the format and give no program or data. Read the five numbered field maps on stdout. This informational request returns 1 in the fixed release; CWL usually marks it failed. The tested cwltool still returned the 412-byte capture.stdout. A misspelled format also prints this table with exit 1, so check that the requested argument was help.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              }
            ],
            "common": [
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select help as the format and give no program or data. Read the five numbered field maps on stdout. This informational request returns 1 in the fixed release; CWL usually marks it failed. The tested cwltool still returned the 412-byte capture.stdout. A misspelled format also prints this table with exit 1, so check that the requested argument was help.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "help"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-format-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "format"
                      },
                      "value": "help"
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/format-list/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/unknown-format/stdout.txt"
                ]
              }
            ],
            "results": [
              "format-table",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/format-list/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/unknown-format/stdout.txt"
            ]
          },
          {
            "key": "fasta-file",
            "label": "List FASTA names and lengths from files",
            "doc": "Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Give named files in the example's format. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Give named files in the example's format. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "fastx.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Give named files in the example's format. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "fastx.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fa.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-gzip/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-gzip/stdout.txt"
            ]
          },
          {
            "key": "fasta-stream",
            "label": "List FASTA names and lengths from stdin",
            "doc": "Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Pipe one finite input and omit the file operands. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Pipe one finite input and omit the file operands. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "fastx.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Use FASTA input, including wrapped sequences. The script prints record number, name, length, joined sequence, quality and comment. FASTA quality is empty. The first record north has length 4 and comment 'note one'. Pipe one finite input and omit the file operands. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fa.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "fastx.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-compressed-stream/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fasta-compressed-stream/stdout.txt"
            ]
          },
          {
            "key": "fastq-file",
            "label": "Measure FASTQ quality and GC from files",
            "doc": "Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Give named files in the example's format. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Give named files in the example's format. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "qc.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Give named files in the example's format. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "qc.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastq-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qc.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-gzip/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qc.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-gzip/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq"
            ]
          },
          {
            "key": "fastq-stream",
            "label": "Measure FASTQ quality and GC from stdin",
            "doc": "Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Pipe one finite input and omit the file operands. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Pipe one finite input and omit the file operands. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "qc.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Use four-line FASTQ with matching sequence and Phred+33 quality lengths. The script prints name, length, GC fraction (G or C divided by all sequence characters), mean Phred score and count at or above 20. For r1, ACGN and !5I? give 4, 0.500, 22.500 and 3. Check the fourth line of the original FASTQ to reproduce the quality result. A last record with too few quality characters made both the file and pipe examples silently stop after the preceding valid record with exit 0. Compare result identifiers and counts with the original FASTQ. Pipe one finite input and omit the file operands. qc.awk contains {printf \"%s\\t%d\\t%.3f\\t%.3f\\t%d\\n\", $name, length($seq), gc($seq), meanqual($qual), qualcount($qual,20)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fq.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "qc.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastq-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qc.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-compressed-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qc.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fq.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastq-compressed-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq"
            ]
          },
          {
            "key": "sam-file",
            "label": "Inspect alignment flags and positions from files",
            "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Give named files in the example's format. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Give named files in the example's format. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sam.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alignments.sam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Give named files in the example's format. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sam.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alignments.sam.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sam-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "sam"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-gzip/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-gzip/stdout.txt"
            ]
          },
          {
            "key": "sam-stream",
            "label": "Inspect alignment flags and positions from stdin",
            "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Pipe one finite input and omit the file operands. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Pipe one finite input and omit the file operands. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "alignments.sam"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sam.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. Pipe one finite input and omit the file operands. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "alignments.sam.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sam.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sam-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "sam"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-compressed-stream/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-compressed-stream/stdout.txt"
            ]
          },
          {
            "key": "sam-pass-header",
            "label": "Preserve headers while processing sam",
            "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. With -H, the interpreter writes original @ header lines to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply SAM text. The script prints NR, query name, flag, reference, original one-based position, MAPQ and the flag's bit 4. The first alignment is record 3 after two headers. An unplaced read has position 0. Binary BAM needs conversion to SAM text before input. With -H, the interpreter writes original @ header lines to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. sam.awk contains {print NR,$qname,$flag,$rname,$pos,$mapq,and($flag,4)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "copy_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sam.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alignments.sam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sam-pass-header",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "copy_headers"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "copy_headers"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "sam"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-pass-header/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sam.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/sam-pass-header/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
            ]
          },
          {
            "key": "variants-file",
            "label": "Read VCF alleles and sample data from files",
            "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Give named files in the example's format. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Give named files in the example's format. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "vcf"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "vcf.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "variants.vcf"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Give named files in the example's format. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "vcf"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "vcf.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "variants.vcf.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "vcf"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-gzip/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-gzip/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
            ]
          },
          {
            "key": "variants-stream",
            "label": "Read VCF alleles and sample data from stdin",
            "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Pipe one finite input and omit the file operands. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Pipe one finite input and omit the file operands. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "variants.vcf"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "vcf"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "vcf.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. Pipe one finite input and omit the file operands. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "variants.vcf.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "vcf"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "vcf.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "vcf"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-compressed-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-compressed-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
            ]
          },
          {
            "key": "variants-pass-header",
            "label": "Preserve headers while processing variants",
            "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. With -H, the interpreter writes original # VCF metadata and column headings to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply VCF text. The fixed names cover the first eight fields. The example reads the complete sample string in column 10 numerically after FORMAT. At one-based position 8 the artificial call has A, C and sample 0/1 with FORMAT=GT. With GT:DP the same field reads 0/1:17. To extract only GT, use FORMAT to locate its index for each record. Use the sample-name task for selection by a header label. With -H, the interpreter writes original # VCF metadata and column headings to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. vcf.awk contains {print NR,$chrom,$pos,$id,$ref,$alt,$qual,$filter,$info,$10} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "copy_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "vcf"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "vcf.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "variants.vcf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-variants-pass-header",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "copy_headers"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "copy_headers"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "vcf"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-pass-header/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/vcf.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/variants-pass-header/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
            ]
          },
          {
            "key": "bed-file",
            "label": "Measure BED interval width from files",
            "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Give named files in the example's format. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Give named files in the example's format. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "bed.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Give named files in the example's format. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "bed.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bed-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "bed"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-gzip/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-gzip/stdout.txt"
            ]
          },
          {
            "key": "bed-stream",
            "label": "Measure BED interval width from stdin",
            "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Pipe one finite input and omit the file operands. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Pipe one finite input and omit the file operands. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "regions.bed"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "bed.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. Pipe one finite input and omit the file operands. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "regions.bed.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "bed.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bed-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "bed"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-compressed-stream/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-compressed-stream/stdout.txt"
            ]
          },
          {
            "key": "bed-pass-header",
            "label": "Preserve headers while processing bed",
            "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. With -H, the interpreter writes original # BED comments to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply tab-separated BED with at least the coordinate columns. The example also uses column 4 for a label. BED starts are zero-based and ends exclusive. The record chrT 0 4 has width 4. A leading # comment contributes to NR and FNR. With -H, the interpreter writes original # BED comments to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. bed.awk contains {print NR,FNR,$chrom,$start,$end,$name,$end-$start} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "copy_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "bed.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bed-pass-header",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "copy_headers"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "copy_headers"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "bed"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-pass-header/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/bed.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/regions.bed",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/bed-pass-header/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
            ]
          },
          {
            "key": "gff-file",
            "label": "Inspect nine-column GFF coordinates and attributes from files",
            "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Give named files in the example's format. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Give named files in the example's format. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gff"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gff.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "annotations.gff"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Give named files in the example's format. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gff"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gff.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "annotations.gff.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gff-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "gff"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-gzip/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-gzip/stdout.txt"
            ]
          },
          {
            "key": "gff-stream",
            "label": "Inspect nine-column GFF coordinates and attributes from stdin",
            "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Pipe one finite input and omit the file operands. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Pipe one finite input and omit the file operands. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "annotations.gff"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gff"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gff.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. Pipe one finite input and omit the file operands. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "annotations.gff.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gff"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gff.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gff-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "gff"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-compressed-stream/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-compressed-stream/stdout.txt"
            ]
          },
          {
            "key": "gff-pass-header",
            "label": "Preserve headers while processing gff",
            "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. With -H, the interpreter writes original # GFF directives to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply standard nine-column GFF. The original interval 2..7 is one-based and inclusive. In THIS release, $filter, $strand, $group and $attribute refer to columns 7, 8, 9 and 10. For standard GFF use $7 for strand, $8 for phase and $9 for attributes. The example prints the numeric and named fields side by side. Its strand is '-', its phase is 2, and $attribute is empty. With -H, the interpreter writes original # GFF directives to stdout when each header is encountered. A comment between two records or the next file's header can therefore follow prior data. Header lines bypass the AWK data action. gff.awk contains {print NR,$seqname,$feature,$start,$end,$7,$8,$9,$filter,$strand,$group,\"[\" $attribute \"]\"} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "copy_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gff"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gff.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "annotations.gff"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gff-pass-header",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "copy_headers"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "copy_headers"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "gff"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-pass-header/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gff.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/annotations.gff",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/gff-pass-header/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
            ]
          },
          {
            "key": "headers-file",
            "label": "Read a table by its header names from files",
            "doc": "Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Give named files in the example's format. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Give named files in the example's format. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "head.tsv"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Give named files in the example's format. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "head.tsv.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-headers-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-gzip/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-gzip/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
            ]
          },
          {
            "key": "headers-stream",
            "label": "Read a table by its header names from stdin",
            "doc": "Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Pipe one finite input and omit the file operands. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Pipe one finite input and omit the file operands. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "head.tsv"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Use gzip-encoded input containing the same records. Supply a tab-separated table with a single header on line 1. Prepare one nonempty label without whitespace per column. Even with -t the name scanner splits on all whitespace and collapses adjacent separators. With an empty second heading, the name C selects column 2 rather than column 3. Punctuation becomes an underscore and a leading digit gains an underscore. The header is itself processed. Both Sample-A and Sample_A map to $Sample_A, which takes the later column. In the first data row it yields 11. Use distinct normalized names when preparing your own table. Pipe one finite input and omit the file operands. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "head.tsv.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-headers-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv.gz",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-compressed-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv.gz",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/headers-compressed-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
            ]
          },
          {
            "key": "header-alias",
            "label": "Use the long header mode spelling",
            "doc": "Select header as the alias of hdr. The first row of the tabular input supplies field names and also appears in output. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select header as the alias of hdr. The first row of the tabular input supplies field names and also appears in output. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "header"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "head.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-alias",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "header"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-alias/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-alias/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
            ]
          },
          {
            "key": "header-skip",
            "label": "Print only the data rows in a named table",
            "doc": "The script skips NR 1 and prints Item_ID, _2_score and Sample_A from one table. The two data rows give a, 3, 11 and b, 4, 12. header-data.awk contains NR>1 { print $Item_ID, $_2_score, $Sample_A } Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The script skips NR 1 and prints Item_ID, _2_score and Sample_A from one table. The two data rows give a, 3, 11 and b, 4, 12. header-data.awk contains NR>1 { print $Item_ID, $_2_score, $Sample_A } Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header-data.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "head.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-skip",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header-data.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-skip/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header-data.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-skip/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
            ]
          },
          {
            "key": "header-two-files",
            "label": "Check header mapping across two tables",
            "doc": "Read both tables in the listed order. The first header establishes names for the entire invocation. A second header is processed as data and its columns are not remapped. In the reordered example the final line maps to 6, c, 17. Align the schemas before combining tables for analysis. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read both tables in the listed order. The first header establishes names for the entire invocation. A second header is processed as data and its columns are not remapped. In the reordered example the final line maps to 6, c, 17. Align the schemas before combining tables for analysis. header.awk contains {print NR,FNR,$Item_ID,$_2_score,$Sample_A} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "header.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "head.tsv"
                      },
                      {
                        "class": "File",
                        "location": "reordered.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-two-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 2
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reordered.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-two-files/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/header.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reordered.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/header-two-files/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv"
            ]
          },
          {
            "key": "fastx-count-bases",
            "label": "Calculate GC fraction from FASTA",
            "doc": "The program prints the identifier, total sequence length and GC fraction. A lowercase g counts as G. north has ACgN and a fraction of 0.500. The denominator includes N. gc.awk contains {printf \"%s\\t%d\\t%.3f\\n\",$name,length($seq),gc($seq)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The program prints the identifier, total sequence length and GC fraction. A lowercase g counts as G. north has ACgN and a fraction of 0.500. The denominator includes N. gc.awk contains {printf \"%s\\t%d\\t%.3f\\n\",$name,length($seq),gc($seq)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "gc.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastx-count-bases",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gc.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-count-bases/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/gc.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-count-bases/stdout.txt"
            ]
          },
          {
            "key": "fastx-reverse",
            "label": "Write reverse-complement FASTA",
            "doc": "Read named FASTA and print each FASTA header and reverse complement to stdout. Pass a temporary string to revcomp when preserving the original value matters. The example writes NcGT for ACgN. rc.awk contains {print \">\"$name; print revcomp(substr($seq,1))} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read named FASTA and print each FASTA header and reverse complement to stdout. Pass a temporary string to revcomp when preserving the original value matters. The example writes NcGT for ACgN. rc.awk contains {print \">\"$name; print revcomp(substr($seq,1))} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "rc.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastx-reverse",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/rc.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-reverse/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/rc.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-reverse/stdout.txt"
            ]
          },
          {
            "key": "fastx-trim",
            "label": "Inspect quality-trimming offsets",
            "doc": "Supply FASTQ with Phred+33 qualities. trimq writes a zero-based start and exclusive end into its second and third variable arguments. Its optional fourth argument defaults to error probability 0.05. Use start+1 and end-start with AWK substr. The example prints the sequence slice and both offsets: !!II! gives 2..4 and AC. This release returns the whole 0..4 span for uniformly low !!!! when no subinterval improves its score. trim.awk contains {trimq($qual,b,e); print $name,b,e,substr($seq,b+1,e-b)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply FASTQ with Phred+33 qualities. trimq writes a zero-based start and exclusive end into its second and third variable arguments. Its optional fourth argument defaults to error probability 0.05. Use start+1 and end-start with AWK substr. The example prints the sequence slice and both offsets: !!II! gives 2..4 and AC. This release returns the whole 0..4 span for uniformly low !!!! when no subinterval improves its score. trim.awk contains {trimq($qual,b,e); print $name,b,e,substr($seq,b+1,e-b)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "trim.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "qualities.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastx-trim",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/trim.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qualities.fq",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-trim/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/addon.c",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/trim-default-explicit/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/trim.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/qualities.fq",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-trim/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/incomplete-last-fastq/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/short-last.fq",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/addon.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/trim-default-explicit/stdout.txt"
            ]
          },
          {
            "key": "fastx-files",
            "label": "Combine records from multiple FASTA files",
            "doc": "Supply two or more FASTA files in reading order. Joined records go to stdout; NR continues from the first file, and the third record is extra. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two or more FASTA files in reading order. Joined records go to stdout; NR continues from the first file, and the third record is extra. fastx.awk contains {print NR, $name, length($seq), $seq, $qual, $comment} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastx"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "fastx.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fa"
                      },
                      {
                        "class": "File",
                        "location": "part.fa"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastx-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "fastx"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 2
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/part.fa",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-files/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/fastx.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/reads.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/part.fa",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/fastx-files/stdout.txt"
            ]
          },
          {
            "key": "generic-file",
            "label": "Read ordinary text with AWK",
            "doc": "Use a trusted program file and one or more named, uncompressed text files. Without a format selector, ordinary whitespace separates fields. The example prints the within-file row number and the first two fields to stdout. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a trusted program file and one or more named, uncompressed text files. Without a format selector, ordinary whitespace separates fields. The example prints the within-file row number and the first two fields to stdout. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-generic-file",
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
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-file/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-file/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c"
            ]
          },
          {
            "key": "generic-stdin",
            "label": "Read ordinary text from a pipe",
            "doc": "Supply the program file and connect a finite plain-text stream. Omit the file list. The sample prints row number 1 with alpha and 2, then row number 2 with beta and 7. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the program file and connect a finite plain-text stream. Omit the file list. The sample prints row number 1 with alpha and 2, then row number 2 with beta and 7. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "plain.tsv"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-generic-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-stdin/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-stdin/stdout.txt"
            ]
          },
          {
            "key": "explicit-dash",
            "label": "Select stdin as the data operand",
            "doc": "Pass the literal dash as the data operand, connect a finite plain-text stream and give the program as a named file. This example produces the same two rows as the implicit pipe form. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "data_stdin"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "data_stdin"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the literal dash as the data operand, connect a finite plain-text stream and give the program as a named file. This example produces the same two rows as the implicit pipe form. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "plain.tsv"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "data_stdin"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-explicit-dash",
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
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "data_stdin"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "data_stdin"
                              },
                              "value": "-"
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/explicit-dash/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/explicit-dash/stdout.txt"
            ]
          },
          {
            "key": "generic-files",
            "label": "Read multiple ordinary text files in order",
            "doc": "Supply two or more named plain-text files. AWK resets FNR for the first record of the next file. Here gamma has FNR 1 following the two rows of plain.tsv. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two or more named plain-text files. AWK resets FNR for the first record of the next file. Here gamma has FNR 1 following the two rows of plain.tsv. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      },
                      {
                        "class": "File",
                        "location": "second.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-generic-files",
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
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 2
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/second.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-files/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/second.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/generic-files/stdout.txt"
            ]
          },
          {
            "key": "tab",
            "label": "Print a tab-delimited text result",
            "doc": "With -t, both FS and OFS are tab. The program writes three tab-separated columns from plain.tsv. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With -t, both FS and OFS are tab. The program writes three tab-separated columns from plain.tsv. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tab",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/tab/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/tab/stdout.txt"
            ]
          },
          {
            "key": "csv",
            "label": "Set an input field separator",
            "doc": "Supply a separator and a plainly delimited text file. The example uses comma for FS. Ordinary print output retains its space separator. Quoted CSV fields and embedded commas require a CSV-aware parser. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "separator"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "separator"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a separator and a plainly delimited text file. The example uses comma for FS. Ordinary print output retains its space separator. Quoted CSV fields and embedded commas require a CSV-aware parser. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "separator"
                    },
                    "value": ","
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.csv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-csv",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "separator"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "separator"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.csv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/csv/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.csv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/csv/stdout.txt"
            ]
          },
          {
            "key": "literal-t",
            "label": "Read tab fields while retaining the default output separator",
            "doc": "This version interprets the literal single letter t after -F as a tab character. Text separated only by spaces remains one field. Use -t to also set the output separator to tab. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "separator"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "separator"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "This version interprets the literal single letter t after -F as a tab character. Text separated only by spaces remains one field. Use -t to also set the output separator to tab. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "separator"
                    },
                    "value": "t"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "spaced.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-literal-t",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "separator"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "separator"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/spaced.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/literal-t/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/spaced.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/literal-t/stdout.txt"
            ]
          },
          {
            "key": "assign-before",
            "label": "Set an AWK variable before BEGIN",
            "doc": "Give -v an assignment in one argument. The script reads factor in BEGIN and multiplies column 2 by it. factor=3 yields initial 3, then alpha 6 and beta 21. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give -v an assignment in one argument. The script reads factor in BEGIN and multiplies column 2 by it. factor=3 yields initial 3, then alpha 6 and beta 21. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "variable"
                    },
                    "value": "factor=3"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaled.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assign-before",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "variable"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "variable"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-before/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-before/stdout.txt"
            ]
          },
          {
            "key": "assign-at-file",
            "label": "Assign a variable when reading the first data file",
            "doc": "Place factor=3 between the program and the data file. BEGIN sees an unset factor; the data rules see 3. Use -v instead when BEGIN needs the assigned value. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "at_file"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "at_file"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place factor=3 between the program and the data file. BEGIN sees an unset factor; the data rules see 3. Use -v instead when BEGIN needs the assigned value. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaled.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "at_file"
                    },
                    "value": "factor=3"
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assign-at-file",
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
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "at_file"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "at_file"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-at-file/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-at-file/stdout.txt"
            ]
          },
          {
            "key": "assign-twice",
            "label": "Apply two early assignments in order",
            "doc": "Two -v options set factor to 2 and then 3. The last assignment to that variable is visible before BEGIN. The first output is initial 3. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "variable"
              },
              {
                "input": "next_variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "variable"
              },
              {
                "input": "next_variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Two -v options set factor to 2 and then 3. The last assignment to that variable is visible before BEGIN. The first output is initial 3. scaled.awk contains BEGIN {print \"initial\",factor} {print $1,$2*factor} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "variable"
                    },
                    "value": "factor=2"
                  },
                  {
                    "ref": {
                      "input": "next_variable"
                    },
                    "value": "factor=3"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "scaled.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assign-twice",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "variable"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "variable"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "next_variable"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "next_variable"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-twice/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/scaled.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/assign-twice/stdout.txt"
            ]
          },
          {
            "key": "two-scripts",
            "label": "Load two AWK program files",
            "doc": "Supply a first and a second program in source order and a named data file. End both program files with a newline: this release concatenates source text without inserting one. A final comment without a newline can silently consume the first line of the next script. prefix.awk adds a BEGIN action before the per-row program. The first output line is start. prefix.awk contains BEGIN { print \"start\" } generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "next_program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "next_program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a first and a second program in source order and a named data file. End both program files with a newline: this release concatenates source text without inserting one. A final comment without a newline can silently consume the first line of the next script. prefix.awk adds a BEGIN action before the per-row program. The first output line is start. prefix.awk contains BEGIN { print \"start\" } generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "prefix.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "next_program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-two-scripts",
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
                            "input": "program"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "next_program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/prefix.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/two-scripts/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-own-02/own-concat-no-break/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-own-02/own-concat-with-break/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/prefix.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/two-scripts/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-own-02/own-concat-no-break/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-own-02/own-concat-with-break/stdout.txt"
            ]
          },
          {
            "key": "program-stdin",
            "label": "Supply the AWK program through stdin",
            "doc": "Use -f with the literal dash, supply named data and pipe a complete trusted program as a finite stream. The example pipes generic.awk and reads plain.tsv. Stdin is consumed as source code. The program stream in generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of trusted AWK program source. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "program_stdin"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "program_stdin"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use -f with the literal dash, supply named data and pipe a complete trusted program as a finite stream. The example pipes generic.awk and reads plain.tsv. Stdin is consumed as source code. The program stream in generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "generic.awk"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program_stdin"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-program-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "program_stdin"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "program_stdin"
                              },
                              "value": "-"
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/program-stdin/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/program-stdin/stdout.txt"
            ]
          },
          {
            "key": "begin-only",
            "label": "Run a BEGIN-only program",
            "doc": "Give a program containing only a BEGIN rule and leave data inputs empty. The sample evaluates 2+3 and prints local AWK constant 5. begin.awk contains BEGIN { print \"local AWK constant\", 2+3 } Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a program containing only a BEGIN rule and leave data inputs empty. The sample evaluates 2+3 and prints local AWK constant 5. begin.awk contains BEGIN { print \"local AWK constant\", 2+3 } Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "begin.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-begin-only",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/begin.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/begin-only/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/begin.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/begin-only/stdout.txt"
            ]
          },
          {
            "key": "safe-print",
            "label": "Read a table in BWK restricted mode",
            "doc": "Run the supplied trusted plain-text program with -safe. The sample still reads both rows. This BWK switch restricts program features and access to ENVIRON. It supplies no general isolation for untrusted code. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "restricted"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "restricted"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the supplied trusted plain-text program with -safe. The sample still reads both rows. This BWK switch restricts program features and access to ENVIRON. It supplies no general isolation for untrusted code. generic.awk contains {print FNR,$1,$2} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "restricted"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "generic.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-safe-print",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "restricted"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "restricted"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/safe-print/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/generic.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/safe-print/stdout.txt"
            ]
          },
          {
            "key": "custom-output",
            "label": "Write a named tabular report",
            "doc": "The example supplies -v out=report.tsv and the accompanying writing program. Its > redirection writes or replaces that relative file in the job directory. The captured stdout is empty. Read named_reports for report.tsv. Choose a fresh destination distinct from input files and capture.stdout. write.awk contains {print $1,$2 > out} END {close(out)}",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The example supplies -v out=report.tsv and the accompanying writing program. Its > redirection writes or replaces that relative file in the job directory. The captured stdout is empty. Read named_reports for report.tsv. Choose a fresh destination distinct from input files and capture.stdout. write.awk contains {print $1,$2 > out} END {close(out)}",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "variable"
                    },
                    "value": "out=report.tsv"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "write.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-custom-output",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "variable"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "variable"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/write.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/custom-output/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/custom-output/outputs/report.tsv"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/write.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/custom-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/custom-output/outputs/report.tsv"
            ]
          },
          {
            "key": "other-output",
            "label": "Locate an output outside the declared report suffixes",
            "doc": "The same trusted program writes report.data from its out assignment. stdout is empty. The native job directory contains report.data, outside the .tsv/.txt collection. Arrange to retain that work directory before running or choose a collected extension. write.awk contains {print $1,$2 > out} END {close(out)}",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "variable"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The same trusted program writes report.data from its out assignment. stdout is empty. The native job directory contains report.data, outside the .tsv/.txt collection. Arrange to retain that work directory before running or choose a collected extension. write.awk contains {print $1,$2 > out} END {close(out)}",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "variable"
                    },
                    "value": "out=report.data"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "write.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "plain.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-other-output",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "variable"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "variable"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/write.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/other-output/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/other-output/outputs/report.data"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "reports"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/write.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/plain.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/other-output/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/other-output/outputs/report.data"
            ]
          },
          {
            "key": "functions",
            "label": "Check string, bitwise and quality functions",
            "doc": "This BEGIN-only program prints observed reverse and revcomp values, bitwise results and quality counts. Directly passing ordinary string variables changed the original variable in this release. The final 3 and 2 count Phred scores at thresholds 20 and 21. functions.awk contains BEGIN {x=\"ACG\"; y=reverse(x); print x,y; z=\"AaCGN\"; w=revcomp(z);print z,w;print and(5,3),or(5,3),xor(5,3);print qualcount(\"!5I?\",20),qualcount(\"!5I?\",21)} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "This BEGIN-only program prints observed reverse and revcomp values, bitwise results and quality counts. Directly passing ordinary string variables changed the original variable in this release. The final 3 and 2 count Phred scores at thresholds 20 and 21. functions.awk contains BEGIN {x=\"ACG\"; y=reverse(x); print x,y; z=\"AaCGN\"; w=revcomp(z);print z,w;print and(5,3),or(5,3),xor(5,3);print qualcount(\"!5I?\",20),qualcount(\"!5I?\",21)} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "functions.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-functions",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "program"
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/functions.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/functions/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/functions.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/functions/stdout.txt"
            ]
          },
          {
            "key": "unmapped-sam",
            "label": "Select unmapped alignments from SAM",
            "doc": "The trusted predicate and($flag,4) retains original data lines with the unmapped bit set. Only the artificial record unplaced appears. This form omits SAM headers. unmapped.awk contains and($flag,4) Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The trusted predicate and($flag,4) retains original data lines with the unmapped bit set. Only the artificial record unplaced appears. This form omits SAM headers. unmapped.awk contains and($flag,4) Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "unmapped.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alignments.sam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unmapped-sam",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "sam"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/unmapped.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unmapped-sam/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/unmapped.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unmapped-sam/stdout.txt"
            ]
          },
          {
            "key": "mapped-sam-header",
            "label": "Retain the SAM header and mapped alignments",
            "doc": "Use -H with a trusted predicate that keeps records whose unmapped bit is clear. Each header line is copied when encountered, independently of the data predicate. The example emits the two initial @ lines and only the left alignment. Later headers are copied when encountered. mapped.awk contains !and($flag,4) Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "copy_headers"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use -H with a trusted predicate that keeps records whose unmapped bit is clear. Each header line is copied when encountered, independently of the data predicate. The example emits the two initial @ lines and only the left alignment. Later headers are copied when encountered. mapped.awk contains !and($flag,4) Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "copy_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapped.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "alignments.sam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mapped-sam-header",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "copy_headers"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "copy_headers"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "sam"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "tabs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/mapped.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/mapped-sam-header/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/mapped.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/alignments.sam",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/mapped-sam-header/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/interleaved-bed-comment/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/repeated-sam-headers/stdout.txt"
            ]
          },
          {
            "key": "header-sample",
            "label": "Read a VCF sample by column name",
            "doc": "Prepare a tab-separated text file from VCF by removing only the leading ## metadata lines. Keep the #CHROM header as the very first line. The program skips this header after mapping its names and prints chromosome, position and the complete sample alpha column. Its contents can include several colon-separated values, such as 0/1:17 for GT:DP. Expected row: chrT, 8, 0/1. Read the supplied original VCF and prepared table to check which header was retained. sample.awk contains NR>1 { print $_CHROM, $POS, $alpha } Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a tab-separated text file from VCF by removing only the leading ## metadata lines. Keep the #CHROM header as the very first line. The program skips this header after mapping its names and prints chromosome, position and the complete sample alpha column. Its contents can include several colon-separated values, such as 0/1:17 for GT:DP. Expected row: chrT, 8, 0/1. Read the supplied original VCF and prepared table to check which header was retained. sample.awk contains NR>1 { print $_CHROM, $POS, $alpha } Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample-columns.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-sample",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-columns.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/header-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unprepared-vcf-header/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-columns.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/header-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unprepared-vcf-header/stderr.txt"
            ]
          },
          {
            "key": "vcf-genotype",
            "label": "Extract a genotype from a named VCF sample",
            "doc": "Prepare a table beginning with the #CHROM header, followed by records. For each record, match GT in the FORMAT column to the correspondingly positioned value in the named sample alpha. On GT:DP with 0/1:17 and DP:GT with 21:1/1, the example prints genotypes 0/1 and 1/1. A record without a GT key produces no output. genotype.awk contains NR>1 {n=split($FORMAT,k,\":\");split($alpha,v,\":\");for(i=1;i<=n;i++)if(k[i]==\"GT\")print $_CHROM,$POS,v[i]} Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              },
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a table beginning with the #CHROM header, followed by records. For each record, match GT in the FORMAT column to the correspondingly positioned value in the named sample alpha. On GT:DP with 0/1:17 and DP:GT with 21:1/1, the example prints genotypes 0/1 and 1/1. A record without a GT key produces no output. genotype.awk contains NR>1 {n=split($FORMAT,k,\":\");split($alpha,v,\":\");for(i=1;i<=n;i++)if(k[i]==\"GT\")print $_CHROM,$POS,v[i]} Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "genotype.awk"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample-values.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-vcf-genotype",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/genotype.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/genotype.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/filename-controls.json",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-genotype-01/own-named-per-format/stderr.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-dot-relative/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/independent/native-filenames-01/normal-renamed/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt"
            ]
          },
          {
            "key": "header-sample-stream",
            "label": "Read a named VCF sample from a prepared pipe",
            "doc": "Feed the prepared table beginning with #CHROM, followed by VCF records, through a finite pipe. The program reads $_CHROM, $POS and the entire $alpha field and prints chrT, 8, 0/1 for FORMAT=GT. For GT:DP the value can include a colon and depth. Remove leading ## metadata before connecting the pipe. sample.awk contains NR>1 { print $_CHROM, $POS, $alpha } Read the script's printed records or text in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Connect a finite external stream of record data matching the chosen format. Use the direct tagged wrapper or a caller that connects the process stdin. Plain cwltool has no stdin binding on this entry. Piping to the cwltool frontend leaves the Bioawk child at EOF."
            },
            "inputs": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "common": [
              {
                "input": "tabs"
              },
              {
                "input": "format"
              },
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Feed the prepared table beginning with #CHROM, followed by VCF records, through a finite pipe. The program reads $_CHROM, $POS and the entire $alpha field and prints chrT, 8, 0/1 for FORMAT=GT. For GT:DP the value can include a colon and depth. Remove leading ## metadata before connecting the pipe. sample.awk contains NR>1 { print $_CHROM, $POS, $alpha } Read the script's printed records or text in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "sample-columns.tsv"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tabs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "hdr"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample.awk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-sample-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tabs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "tabs"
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
                                "input": "format"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "format"
                              },
                              "value": "hdr"
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "program"
                          }
                        }
                      ]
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
                          "input": "restricted"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "copy_headers"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "separator"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_variable"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "next_program"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "program_stdin"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "at_file"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "data_stdin"
                        }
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
                              "input": "files"
                            }
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "max": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs required for this task. Leave selectors for other queries, programs and input sources unused.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample.awk",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-columns.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/header-sample-stream/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
                  "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unprepared-vcf-header/stderr.txt"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample.awk",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-columns.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/header-sample-stream/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/empty-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/space-in-header-cell/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-empty.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/head-space.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/sample-values.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-whole-sample/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-boundaries-01/vcf-genotype/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/fixtures/inputs/variants.vcf",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-usage-01/unprepared-vcf-header/stderr.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The AWK program controls stdout. Read its record output in capture.stdout. A program that redirects all output can leave it empty. The format-name query writes its listing to stdout and returns exit 1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for syntax, missing input and bad-assignment diagnostics. The tested missing file and malformed -v assignment exit 2. A failing CWL job may retain output only in its work directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/installed-commands.json"
            ]
          },
          {
            "key": "query-version",
            "label": "Read the interpreter version",
            "doc": "capture.stdout contains awk version 20110810. Use the package launcher to read 1.0-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/version/stdout.txt"
            ]
          },
          {
            "key": "format-table",
            "label": "Predefined field maps",
            "doc": "Five maps are printed to stdout, and the query exits 1. Header-derived hdr and header are accepted separately and do not appear in this listing. An unrecognized format prints the identical table with the same exit code. Check the literal format argument.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/format-list/stdout.txt",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/unknown-format/stdout.txt"
            ]
          },
          {
            "key": "reports",
            "label": "Files written by the AWK program",
            "doc": "The example with out=report.tsv creates or overwrites that file in the job directory and returns it in named_reports. A differently suffixed result such as report.data needs explicit retention from the work directory. No report is guaranteed for an arbitrary program.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/custom-output/outputs/report.tsv",
              "../../../../../../logs/bio/tools/bioawk/1.0-r1/rev-1/native-01/other-output/outputs/report.data"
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
