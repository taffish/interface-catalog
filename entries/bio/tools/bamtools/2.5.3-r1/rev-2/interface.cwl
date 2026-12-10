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
  "taffish:entryBasis": "Native program inventory: Tagged public executable bamtools, its root help/version, and all 13 subcommands listed by the fixed ARM64 binary. Wrapper routing is retained; PATH commands are not inferred from subcommand names. The graph also includes the TAFFISH launcher help, package version and compile-only query for 2.5.3-r1.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bamtools",
    "name": "bamtools",
    "version": "2.5.3-r1",
    "command": "taf-bamtools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a BamTools task",
      "doc": "Use taf-bamtools bamtools <subcommand>. Bare taf-bamtools stats is command mode targeting an absent executable, not the stats subcommand. Choose count or stats for alignment summaries, header for metadata, convert for text exports, coverage for a position table, filter for selection, merge/sort/index for BAM organization, random for testing, resolve/revert for flag or quality rewriting, and split for partitions. Root bare/unknown native commands also display help and return 0; this is not evidence that an analysis ran. The wrapper itself supports -h/--help, -v/--version, --compile and --; its package help is distinct from the native root below. The -- separator ends wrapper-option parsing but does not disable command mode: taf-bamtools -- count still targets executable count. Keep the explicit bamtools token for subcommands. Only the matched version is described. The tagged build fetched v2.5.3 without recording an upstream commit; version-matched source and the digest-pinned binary were checked separately.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "List available tasks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the native subcommand navigation.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Inspect native version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the actual executable version.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "doc": "Native version goes to stdout; native root help goes to stderr. CWL capture.stdout can be empty for help.",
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
          "doc": "Native version goes to stdout; native root help goes to stderr. CWL capture.stdout can be empty for help."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native root help is informational stderr and exits 0. An unknown subcommand also exits 0 with this same help."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Launcher controls --compile and --, and direct command-mode aliases are documented here but not extra data fields."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "List available tasks",
            "doc": "Read the native subcommand navigation. No data or stdin. Read stderr.",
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
                "doc": "Read the native subcommand navigation. No data or stdin. Read stderr.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "version",
            "label": "Inspect native version",
            "doc": "Print the actual executable version. No data or stdin. Read stdout. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "version"
              },
              {
                "input": "help"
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
                "doc": "Print the actual executable version. No data or stdin. Read stdout.",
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
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native version goes to stdout; native root help goes to stderr. CWL capture.stdout can be empty for help.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native root help is informational stderr and exits 0. An unknown subcommand also exits 0 with this same help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
      }
    },
    {
      "id": "#convert",
      "class": "CommandLineTool",
      "label": "BamTools convert",
      "doc": "Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "convert"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read convert help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.sam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "format",
          "label": "Export format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "sam",
                "bed",
                "fasta",
                "fastq",
                "json",
                "yaml",
                "pileup"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-format"
          },
          "doc": "Purpose: Choose SAM alignment text, BED intervals, query FASTA/FASTQ, per-record JSON/YAML, or pileup columns.\nValue: One case-sensitive value: sam, bed, fasta, fastq, json, yaml, pileup.\nIf omitted: Required for conversion.\nConditions: BED/YAML need reference-placed records; pileup needs mapped coordinate order. JSON examples require tag-bearing records with simple names and paths; no-tag records and quoted read names/filenames produce invalid JSON despite exit 0. Parse every JSON line. Inspect stderr even on exit 0. See the process description for each format.\nExample: sam",
          "taffish:cli": {
            "origin": "local",
            "short": "-format"
          }
        },
        {
          "id": "noheader",
          "label": "Omit SAM header",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-noheader"
          },
          "doc": "Purpose: Suppress the header lines in SAM output.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: SAM output includes its header.\nConditions: Effective only for SAM conversion; other formats do not use this switch.\nExample: Enable -noheader.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noheader"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Converted text goes to stdout unless out is set. The chosen format determines its columns or record grammar. JSON attempts one object per line but can be invalid even on exit 0; parse every line and read the documented tag/escaping limitations. Read capture.stdout for a CWL stdout export.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.sam",
              "*/*.sam",
              "*.bed",
              "*/*.bed",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.json",
              "*/*.json",
              "*.yaml",
              "*/*.yaml",
              "*.pileup",
              "*/*.pileup",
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
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Converted text goes to stdout unless out is set. The chosen format determines its columns or record grammar. JSON attempts one object per line but can be invalid even on exit 0; parse every line and read the documented tag/escaping limitations. Read capture.stdout for a CWL stdout export."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-region: the direct-file path requires indexes; list-only input does not load indexes and may ignore the requested interval. Regional conversion is outside this form.",
          "-fasta and -mapqual: reference-backed pileup conversion is not modeled.",
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once.",
          "Exact unmodeled native spellings: -region, -fasta, -mapqual."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_convert.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "out"
              },
              {
                "input": "format"
              },
              {
                "input": "noheader"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "format-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "format"
              }
            },
            "doc": "Native requirement: format required.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read convert help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run convert on file input",
            "doc": "Use one existing BAM. Set format=sam for the minimal export; additional examples choose another format. Stdin is unused. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "noheader"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set format=sam for the minimal export; additional examples choose another format. Stdin is unused. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.sam"
                  }
                ]
              },
              {
                "key": "bed",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.bed"
                  }
                ]
              },
              {
                "key": "fasta",
                "doc": "Use the prepared BAM records; inspect the exported bases, qualities and read identifiers. This is not reconstruction of a deduplicated original read library.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fasta"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.fasta"
                  }
                ]
              },
              {
                "key": "fastq",
                "doc": "Use the prepared BAM records; inspect the exported bases, qualities and read identifiers. This is not reconstruction of a deduplicated original read library.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastq"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.fastq"
                  }
                ]
              },
              {
                "key": "json",
                "doc": "panel.bam and the files named by inputs.list contain an RG auxiliary tag on every record and simple read names, reference names and paths without quotes, backslashes or control characters. Parse every output line before accepting JSON; the program does not guarantee escaping for arbitrary strings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "json"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.json"
                  }
                ]
              },
              {
                "key": "yaml",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "yaml"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.yaml"
                  }
                ]
              },
              {
                "key": "pileup",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "pileup"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.pileup"
                  }
                ]
              },
              {
                "key": "sam-records",
                "doc": "SAM rows only, without a header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "noheader"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "format"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run convert on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set format=sam for the minimal export; additional examples choose another format. Stdin is unused. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "noheader"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set format=sam for the minimal export; additional examples choose another format. Stdin is unused. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.sam"
                  }
                ]
              },
              {
                "key": "bed",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bed"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.bed"
                  }
                ]
              },
              {
                "key": "fasta",
                "doc": "Use the prepared BAM records; inspect the exported bases, qualities and read identifiers. This is not reconstruction of a deduplicated original read library.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fasta"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.fasta"
                  }
                ]
              },
              {
                "key": "fastq",
                "doc": "Use the prepared BAM records; inspect the exported bases, qualities and read identifiers. This is not reconstruction of a deduplicated original read library.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "fastq"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.fastq"
                  }
                ]
              },
              {
                "key": "json",
                "doc": "panel.bam and the files named by inputs.list contain an RG auxiliary tag on every record and simple read names, reference names and paths without quotes, backslashes or control characters. Parse every output line before accepting JSON; the program does not guarantee escaping for arbitrary strings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "json"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.json"
                  }
                ]
              },
              {
                "key": "yaml",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "yaml"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.yaml"
                  }
                ]
              },
              {
                "key": "pileup",
                "doc": "placed.bam contains only mapped coordinate-sorted records with valid reference IDs; placed.list names only such files. Read the entry-specific format limitations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "placed.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "pileup"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "export.pileup"
                  }
                ]
              },
              {
                "key": "sam-records",
                "doc": "SAM rows only, without a header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  },
                  {
                    "ref": {
                      "input": "noheader"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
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
                            "input": "filelist"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "format"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run convert on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "format"
              },
              {
                "input": "out"
              },
              {
                "input": "noheader"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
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
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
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
                            "input": "format"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Converted text goes to stdout unless out is set. The chosen format determines its columns or record grammar. JSON attempts one object per line but can be invalid even on exit 0; parse every line and read the documented tag/escaping limitations. Read capture.stdout for a CWL stdout export.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Export BAM alignment records to SAM, BED, FASTA, FASTQ, JSON, YAML or pileup text. Input is BAM in every mode; this tool does not import SAM into BAM. SAM preserves alignment records. FASTA/FASTQ recover query bases, reverse-complementing reverse-strand records; FASTQ reverses qualities and adds /1 or /2 for paired records. These are alignment exports, not a deduplicated reconstruction of original read files. BED is zero-based half-open and requires reference-placed records; an unplaced RefID=-1 record aborts with a partial output. YAML also assumes a valid reference ID, so use placed records only. JSON attempts one object per line, not one surrounding array. In this release, a record with no auxiliary tags produces an invalid trailing comma, and quotes in a read name or input filename are not escaped; these cases still exit 0 with empty stderr. The JSON examples use tag-bearing records with simple names and paths. Parse every output line before consuming it; arbitrary string/tag contents are not guaranteed to be escaped correctly. Pileup uses one-based positions; feed mapped coordinate-sorted records. A sorting diagnostic can accompany exit 0 and incomplete pileup. No biological validity is inferred.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
    },
    {
      "id": "#count",
      "class": "CommandLineTool",
      "label": "BamTools count",
      "doc": "Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "count"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read count help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "region",
          "label": "Genomic interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-region",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict eligible alignment coordinates.\nValue: A zero-based BamTools interval, such as chrA:2..15; chromosome names must match the BAM dictionary. This is not samtools one-based region notation.\nIf omitted: Use the complete input.\nConditions: Count without indexes uses query-length overlap comparisons; indexed queries use index overlap. Random always requires indexes and may keep retrying if the interval has no selectable record.\nExample: chrA:2..15",
          "taffish:cli": {
            "origin": "local",
            "short": "-region"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. A single decimal alignment-record count and newline go to stdout/capture.stdout. It is not a distinct-read count; preserve the original BAM and region/index state.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. A single decimal alignment-record count and newline go to stdout/capture.stdout. It is not a distinct-read count; preserve the original BAM and region/index state."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_count.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "region"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read count help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run count on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "region"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Count within chrA:2..15; retain index state because the fallback semantics differ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrA:2..15"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run count on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "region"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Count within chrA:2..15; retain index state because the fallback semantics differ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrA:2..15"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filelist"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run count on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "region"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Count alignment records, including secondary/supplementary records, duplicates and unmapped records. Repeated input files are counted repeatedly; this is not a unique-read or molecule count. Optional region coordinates are zero-based and written chrA:2..15. The unindexed fallback tests Position + query Length and inclusive comparisons, whereas indexed selection uses BAM overlap logic. At boundaries and with complex CIGAR, the two paths may differ. Preserve the original BAM and index state when comparing counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. A single decimal alignment-record count and newline go to stdout/capture.stdout. It is not a distinct-read count; preserve the original BAM and region/index state.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
    },
    {
      "id": "#coverage",
      "class": "CommandLineTool",
      "label": "BamTools coverage",
      "doc": "Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "coverage"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read coverage help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native reads one BAM stream from stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Without out, stdout/capture.stdout is the headerless reference, zero-based position, alignment-count TSV. With out, read that exact file. Read stderr for sorting diagnostics even on exit 0.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.sam",
              "*/*.sam",
              "*.bed",
              "*/*.bed",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.json",
              "*/*.json",
              "*.yaml",
              "*/*.yaml",
              "*.pileup",
              "*/*.pileup",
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
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Without out, stdout/capture.stdout is the headerless reference, zero-based position, alignment-count TSV. With out, read that exact file. Read stderr for sorting diagnostics even on exit 0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_coverage.cpp"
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
                "input": "infile"
              },
              {
                "input": "out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read coverage help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run coverage on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run coverage on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Without out, stdout/capture.stdout is the headerless reference, zero-based position, alignment-count TSV. With out, read that exact file. Read stderr for sorting diagnostics even on exit 0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Print reference name, zero-based position and pileup alignment count as tab-separated lines without a header. Supply mapped coordinate-sorted BAM records. The pileup engine counts alignments, including duplicates, secondary records and CIGAR-deletion pileup entries; reference skips (N) do not contribute to the count, but their positions can still appear as zero-count rows. This is not deduplicated base-quality-filtered depth. It can emit zero-depth gaps between alignments and an extra trailing zero position, but does not produce a complete reference-wide zero-depth track. Unplaced or out-of-order records can report sorting errors without a nonzero exit. Read the TSV and stderr together, and compare CIGAR and coordinates in the original BAM.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
      "id": "#filter",
      "class": "CommandLineTool",
      "label": "BamTools filter",
      "doc": "Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "filter"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read filter help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "compress",
          "label": "Compress BAM stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-forceCompression"
          },
          "doc": "Purpose: Use compressed BAM blocks when writing BAM to stdout.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Native stdout uses uncompressed BAM blocks; named files are compressed.\nConditions: Do not mistake uncompressed BAM blocks for SAM text.\nExample: Enable -forceCompression.",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceCompression"
          }
        },
        {
          "id": "mapped",
          "label": "Mapped status",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-isMapped"
          },
          "doc": "Purpose: Keep records whose the alignment mapped flag matches this value.\nValue: One case-sensitive value: true, false.\nIf omitted: No restriction on this property; [true] in help is not an active default filter.\nConditions: This is a value-taking native option, not a boolean switch. The selected simple filters are ANDed. A script replaces CLI property filters.\nExample: true",
          "taffish:cli": {
            "origin": "local",
            "short": "-isMapped"
          }
        },
        {
          "id": "duplicate",
          "label": "Duplicate status",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "true",
                "false"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-isDuplicate"
          },
          "doc": "Purpose: Keep records whose the duplicate flag matches this value.\nValue: One case-sensitive value: true, false.\nIf omitted: No restriction on this property; [true] in help is not an active default filter.\nConditions: This is a value-taking native option, not a boolean switch. The selected simple filters are ANDed. A script replaces CLI property filters.\nExample: false",
          "taffish:cli": {
            "origin": "local",
            "short": "-isDuplicate"
          }
        },
        {
          "id": "mapq",
          "label": "Mapping-quality pattern",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-mapQuality",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select records by the native MAPQ pattern.\nValue: A numeric-pattern string, e.g. 40 for exact equality; operators are native syntax.\nIf omitted: No MAPQ restriction.\nConditions: The fixed word encoder refuses < and > in generated arguments. Use a prepared script for >=40 rather than silently changing it to equality. MAPQ 255 is a stored value, not evidence of high quality.\nExample: 40",
          "taffish:cli": {
            "origin": "local",
            "short": "-mapQuality"
          }
        },
        {
          "id": "tag",
          "label": "Tag equality",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "-tag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep records matching an auxiliary tag condition.\nValue: TAG:VALUE, such as RG:group1; tag types and pattern syntax follow native parsing.\nIf omitted: No tag restriction.\nConditions: Absent or incompatible tags do not match. Advanced multiple tag conditions are outside this form.\nExample: RG:group1",
          "taffish:cli": {
            "origin": "local",
            "short": "-tag"
          }
        },
        {
          "id": "script",
          "label": "JSON filter script",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "-script",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use prepared filter objects and a rule expression instead of CLI property filters.\nValue: Existing JSON. A minimal mapped filter is {\"filters\":[{\"id\":\"mapped\",\"isMapped\":true}],\"rule\":\"mapped\"}.\nIf omitted: Use individual CLI property filters; with none, retain all records.\nConditions: The parser reads the JSON rather than a shell program. Rule IDs must refer to its filters. This form does not synthesize or validate arbitrary JSON expressions.\nExample: filter.json with the mapped filter shown above.",
          "taffish:cli": {
            "origin": "local",
            "short": "-script"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-region: indexed and unindexed overlap paths differ; regional selection is outside this form.",
          "-alignmentFlag, -insertSize, -length, -name, -queryBases and the other ten flag filters are outside the selected tasks. Use the native help for their exact spellings.",
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once.",
          "Exact unmodeled native spellings: -region, -alignmentFlag, -insertSize, -length, -name, -queryBases, -isFailedQC, -isFirstMate, -isMateMapped, -isMateReverseStrand, -isPaired, -isPrimaryAlignment, -isProperPair, -isReverseStrand, -isSecondMate, -isSingleton."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_filter.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "mapped"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "mapq"
              },
              {
                "input": "tag"
              },
              {
                "input": "script"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read filter help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run filter on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "mapped"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "mapq"
              },
              {
                "input": "tag"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              },
              {
                "input": "script"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "nonduplicates",
                "doc": "Mapped records whose duplicate flag is false.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "duplicate"
                    },
                    "value": "false"
                  }
                ]
              },
              {
                "key": "mapq",
                "doc": "Mapped records with exact MAPQ 40.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": "40"
                  }
                ]
              },
              {
                "key": "readgroup",
                "doc": "Mapped records with RG=group1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "tag"
                    },
                    "value": "RG:group1"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Emit compressed BAM on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": "true"
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run filter on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "mapped"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "mapq"
              },
              {
                "input": "tag"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "script"
              }
            ],
            "common": [
              {
                "input": "filelist"
              },
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "nonduplicates",
                "doc": "Mapped records whose duplicate flag is false.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "duplicate"
                    },
                    "value": "false"
                  }
                ]
              },
              {
                "key": "mapq",
                "doc": "Mapped records with exact MAPQ 40.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": "40"
                  }
                ]
              },
              {
                "key": "readgroup",
                "doc": "Mapped records with RG=group1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "tag"
                    },
                    "value": "RG:group1"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Emit compressed BAM on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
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
                            "input": "filelist"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": "true"
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run filter on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "mapped"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "mapq"
              },
              {
                "input": "tag"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "script"
              }
            ],
            "common": [
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "true"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": "true"
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "unmapped",
            "label": "Keep unmapped records",
            "doc": "Supply one BAM and mapped=\"false\" as a native string value. No stdin; BAM defaults to stdout. This checks the stored flag and does not attempt realignment. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "mapped"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              },
              {
                "input": "script"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one BAM and mapped=\"false\" as a native string value. No stdin; BAM defaults to stdout. This checks the stored flag and does not attempt realignment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": "false"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unmapped",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": "false"
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "script"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "script",
            "label": "Filter with prepared JSON",
            "doc": "Prepare filter.json with {\"filters\":[{\"id\":\"mapped\",\"isMapped\":true}],\"rule\":\"mapped\"}. Give infile and script; leave individual property fields unused. Native script parsing replaces those fields. No stdin. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "script"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              },
              {
                "input": "mapped"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "mapq"
              },
              {
                "input": "tag"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "script"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare filter.json with {\"filters\":[{\"id\":\"mapped\",\"isMapped\":true}],\"rule\":\"mapped\"}. Give infile and script; leave individual property fields unused. Native script parsing replaces those fields. No stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "script"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.json"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-script",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "script"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mapped"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "duplicate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mapq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tag"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Select alignments by explicit properties or a JSON filter script. Flag filters take the literal strings true or false; they are not no-value switches. Omitted flag filters do not constrain the data, despite the help displaying [true]. The modeled simple filters combine by AND. A supplied script replaces CLI property filters; selected scenarios keep those input paths separate. Numerical property patterns are native strings, not numeric thresholds inferred by a GUI. The fixed word encoder rejects > and < in a generated CLI value; express such patterns in a prepared JSON script or use the original manual CLI.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
    },
    {
      "id": "#header",
      "class": "CommandLineTool",
      "label": "BamTools header",
      "doc": "Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "header"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read header help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The SAM-style (possibly merged) header text goes to stdout/capture.stdout; it contains no alignment rows or counts.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The SAM-style (possibly merged) header text goes to stdout/capture.stdout; it contains no alignment rows or counts."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_header.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read header help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run header on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run header on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filelist"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run header on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Read the SAM-style text header; no alignment counting or payload conversion occurs. Multiple inputs produce the BamMultiReader merged header, which is not a report of header equivalence. Preserve input order, reference dictionary compatibility and read-group identifiers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The SAM-style (possibly merged) header text goes to stdout/capture.stdout; it contains no alignment rows or counts.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
    },
    {
      "id": "#index",
      "class": "CommandLineTool",
      "label": "BamTools index",
      "doc": "Create a BAI index next to a coordinate-sorted, seekable BAM, or a non-standard BamTools BTI index. The native implementation ignores CreateIndex failure and can return 0 silently without creating an index. Check the actual sidecar bytes and then test a matching indexed query; exit 0 is insufficient. Use a writable disposable copy of the BAM and do not replace a trusted index implicitly. Standard CWL File staging is normally read-only and this profile does not provide writable staging: this entry describes the call but does not promise index creation by a generic runner. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "index"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read index help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native defaults to stdin, but an index requires a seekable named file; the selected tasks require infile.\nConditions: Use a coordinate-sorted seekable file and a writable parent for its index. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "bti",
          "label": "BamTools index",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-bti"
          },
          "doc": "Purpose: Write the non-standard BamTools BTI index.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Write the standard BAI index.\nConditions: Check downstream BTI support; its presence does not replace a BAI expected by other tools.\nExample: Enable -bti.",
          "taffish:cli": {
            "origin": "local",
            "short": "-bti"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal indexing has no stdout data. Check the adjacent BAI/BTI itself; stdout and exit 0 cannot establish index creation.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. This entry restricts usage to seekable named BAMs."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal indexing has no stdout data. Check the adjacent BAI/BTI itself; stdout and exit 0 cannot establish index creation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files.",
          "The adjacent BAI/BTI index is not collected by these declared CWL outputs. Retrieve and verify the sidecar separately from the writable scratch input location."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_index.cpp"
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
                "input": "infile"
              },
              {
                "input": "bti"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read index help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "bai",
            "label": "Index a BAM with BAI",
            "doc": "Prepare a writable coordinate-sorted BAM copy. Set infile; leave bti off. Stdin is unused. Check the adjacent BAI itself, not just exit 0. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "help"
              },
              {
                "input": "bti"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a writable coordinate-sorted BAM copy. Set infile; leave bti off. Stdin is unused. Check the adjacent BAI itself, not just exit 0.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bai",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                          "input": "bti"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "index_file"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "bti",
            "label": "Index a BAM with BTI",
            "doc": "Use this only for a consumer that supports BamTools BTI. Give a writable sorted BAM and enable bti. Stdin is unused; inspect the adjacent BTI. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "bti"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "bti"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this only for a consumer that supports BamTools BTI. Give a writable sorted BAM and enable bti. Stdin is unused; inspect the adjacent BTI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "bti"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bti",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bti"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "index_file"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal indexing has no stdout data. Check the adjacent BAI/BTI itself; stdout and exit 0 cannot establish index creation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "index_file",
            "label": "Adjacent index",
            "doc": "BAI is <input>.bai, BTI is <input>.bti. No stdout data is expected. Existence, nonempty bytes and indexed retrieval must be checked: native exit 0 can silently omit this file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
      "id": "#merge",
      "class": "CommandLineTool",
      "label": "BamTools merge",
      "doc": "Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "merge"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read merge help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "compress",
          "label": "Compress BAM stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-forceCompression"
          },
          "doc": "Purpose: Use compressed BAM blocks when writing BAM to stdout.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Native stdout uses uncompressed BAM blocks; named files are compressed.\nConditions: Do not mistake uncompressed BAM blocks for SAM text.\nExample: Enable -forceCompression.",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceCompression"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-region: indexed and linear overlap paths differ; regional merge is not modeled.",
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once.",
          "Exact unmodeled native spellings: -region."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_merge.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read merge help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run merge on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Compress BAM stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run merge on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Compress BAM stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filelist"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run merge on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Merge compatible BAM streams using BamMultiReader. Inputs need matching reference dictionaries and compatible sort order; merge does not sort each file, deduplicate reads, reconcile read groups scientifically or create an index. A file list enables multiple inputs while retaining a single typed parameter. Including the same BAM twice duplicates its records. One input or stdin is also accepted natively as a pass-through BAM rewrite.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
    },
    {
      "id": "#random",
      "class": "CommandLineTool",
      "label": "BamTools random",
      "doc": "Sample alignment records by drawing reference IDs and coordinates, then selecting the first record starting at or after the drawn coordinate. Every input needs an existing matching BAM index, even though native help only recommends one. Sampling permits duplicates and is not uniform sampling over alignment records; it is a testing utility. Sparse/empty eligible intervals can keep retrying without a bounded completion guarantee. Choose an explicit small count and a seed. Zero count writes an empty BAM header. Same seed is not promised to produce identical samples across runtime implementations. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "random"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read random help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "compress",
          "label": "Compress BAM stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-forceCompression"
          },
          "doc": "Purpose: Use compressed BAM blocks when writing BAM to stdout.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Native stdout uses uncompressed BAM blocks; named files are compressed.\nConditions: Do not mistake uncompressed BAM blocks for SAM text.\nExample: Enable -forceCompression.",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceCompression"
          }
        },
        {
          "id": "region",
          "label": "Genomic interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-region",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict eligible alignment coordinates.\nValue: A zero-based BamTools interval, such as chrA:2..15; chromosome names must match the BAM dictionary. This is not samtools one-based region notation.\nIf omitted: Use the complete input.\nConditions: Count without indexes uses query-length overlap comparisons; indexed queries use index overlap. Random always requires indexes and may keep retrying if the interval has no selectable record.\nExample: chrA:2..15",
          "taffish:cli": {
            "origin": "local",
            "short": "-region"
          }
        },
        {
          "id": "count",
          "label": "Number of selections",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-n"
          },
          "doc": "Purpose: Set how many sampled records to write, counting repeats.\nValue: An unsigned count; use a small nonnegative integer. Zero creates an empty BAM.\nIf omitted: Native default is 10000 selections. The named sampling task requires an explicit count.\nConditions: All input files need indexes. The search can retry indefinitely without eligible records. Negative/wrapped counts are outside the selected task.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-seed"
          },
          "doc": "Purpose: Make the random draw sequence repeatable for the same runtime and inputs.\nValue: An unsigned integer; zero is a real explicit seed.\nIf omitted: Seed from the current time.\nConditions: Changing reference order, runtime or data can change the sample; this is not uniform read sampling.\nExample: 17",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. This entry restricts usage to seekable named BAMs."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_random.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "region"
              },
              {
                "input": "count"
              },
              {
                "input": "seed"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read random help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Sample from indexed file",
            "doc": "Prepare nonempty coordinate-sorted BAM(s) with matching indexes; list paths must be visible in the backend. Supply infile and an explicit count. No stdin. Results go to stdout unless out is set. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. This sampling form requires count >= 0 and any explicit seed >= 0; it does not claim native unsigned parsing rejects wrapped negative text.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "count"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "region"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare nonempty coordinate-sorted BAM(s) with matching indexes; list paths must be visible in the backend. Supply infile and an explicit count. No stdin. Results go to stdout unless out is set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "seeded",
                "doc": "Three draws with fixed seed; repeats are possible.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sampled.bam"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Sample only within the stated populated interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrA:2..15"
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "count"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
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
                              "input": "count"
                            }
                          }
                        },
                        {
                          "op": "ge",
                          "ref": {
                            "input": "count"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "seed"
                            }
                          }
                        },
                        {
                          "op": "ge",
                          "ref": {
                            "input": "seed"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Sample from indexed list",
            "doc": "Prepare nonempty coordinate-sorted BAM(s) with matching indexes; list paths must be visible in the backend. Supply filelist and an explicit count. No stdin. Results go to stdout unless out is set. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. This sampling form requires count >= 0 and any explicit seed >= 0; it does not claim native unsigned parsing rejects wrapped negative text.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "count"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "region"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              },
              {
                "input": "count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare nonempty coordinate-sorted BAM(s) with matching indexes; list paths must be visible in the backend. Supply filelist and an explicit count. No stdin. Results go to stdout unless out is set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "seeded",
                "doc": "Three draws with fixed seed; repeats are possible.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sampled.bam"
                  }
                ]
              },
              {
                "key": "interval",
                "doc": "Sample only within the stated populated interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "count"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "chrA:2..15"
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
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
                            "input": "filelist"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "count"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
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
                              "input": "count"
                            }
                          }
                        },
                        {
                          "op": "ge",
                          "ref": {
                            "input": "count"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "seed"
                            }
                          }
                        },
                        {
                          "op": "ge",
                          "ref": {
                            "input": "seed"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Sample alignment records by drawing reference IDs and coordinates, then selecting the first record starting at or after the drawn coordinate. Every input needs an existing matching BAM index, even though native help only recommends one. Sampling permits duplicates and is not uniform sampling over alignment records; it is a testing utility. Sparse/empty eligible intervals can keep retrying without a bounded completion guarantee. Choose an explicit small count and a seed. Zero count writes an empty BAM header. Same seed is not promised to produce identical samples across runtime implementations.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
    },
    {
      "id": "#resolve",
      "class": "CommandLineTool",
      "label": "BamTools resolve",
      "doc": "Estimate per-read-group orientation and fragment-length models, then rewrite proper-pair flags. Choose exactly one mode. makeStats writes a stats file AND a companion <stats>.uniq_names.txt; markPairs requires both from the same preparation and deletes the companion before opening the BAM output. Preserve originals and work on writable copies. twoPass reopens one named BAM and therefore cannot consume stdin. It removes its temporary candidate-name list. This heuristic uses header read groups, mate flags and coordinates; it is not a validation of alignment accuracy. Small synthetic examples only demonstrate file mechanics and can produce non-standard model warnings. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "resolve"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read resolve help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native reads stdin in makeStats/markPairs; twoPass requires a named input file.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. Forbidden in makeStats mode.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "compress",
          "label": "Compress BAM stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-forceCompression"
          },
          "doc": "Purpose: Use compressed BAM blocks when writing BAM to stdout.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Native stdout uses uncompressed BAM blocks; named files are compressed.\nConditions: Do not mistake uncompressed BAM blocks for SAM text. This switch is not allowed in makeStats mode.\nExample: Enable -forceCompression.",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceCompression"
          }
        },
        {
          "id": "make",
          "label": "Prepare pairing statistics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-makeStats"
          },
          "doc": "Purpose: Write per-read-group models and candidate read names.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This mode is not selected.\nConditions: Exactly one mode must be true. Selecting a scenario does not enable its switch.\nExample: Enable -makeStats.",
          "taffish:cli": {
            "origin": "local",
            "short": "-makeStats"
          }
        },
        {
          "id": "mark",
          "label": "Mark proper pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-markPairs"
          },
          "doc": "Purpose: Read saved models and candidate names, then rewrite proper-pair flags.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This mode is not selected.\nConditions: Exactly one mode must be true. Selecting a scenario does not enable its switch.\nExample: Enable -markPairs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-markPairs"
          }
        },
        {
          "id": "two_pass",
          "label": "Prepare and mark in two passes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-twoPass"
          },
          "doc": "Purpose: Read one named BAM twice to prepare models and rewrite flags.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This mode is not selected.\nConditions: Exactly one mode must be true. Selecting a scenario does not enable its switch.\nExample: Enable -twoPass.",
          "taffish:cli": {
            "origin": "local",
            "short": "-twoPass"
          }
        },
        {
          "id": "stats_out",
          "label": "Pairing stats output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "-stats",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save generated pairing models for inspection or a later markPairs run.\nValue: New writable text pathname, such as pairs.stats.\nIf omitted: Required in makeStats. Optional in twoPass, whose temporary names file is bt_resolve_TEMP.uniq_names.txt without this path.\nConditions: makeStats also creates <stats>.uniq_names.txt; preserve both. twoPass consumes/removes its names sidecar. Existing files can be replaced.\nExample: pairs.stats",
          "taffish:cli": {
            "origin": "local",
            "short": "-stats"
          }
        },
        {
          "id": "stats_in",
          "label": "Saved pairing stats input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "-stats",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load models prepared by makeStats for the same BAM/read groups.\nValue: Existing stats file with adjacent .uniq_names.txt candidate names; work on copies.\nIf omitted: Required in markPairs. Not used by makeStats or twoPass.\nConditions: markPairs reads and removes the names sidecar before opening its BAM output. Missing names fail; read-only staging can prevent deletion. Settings stored in the stats file overwrite native settings.\nExample: pairs.stats",
          "taffish:cli": {
            "origin": "local",
            "short": "-stats"
          },
          "secondaryFiles": [
            {
              "pattern": ".uniq_names.txt",
              "required": true
            }
          ]
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. makeStats produces no BAM stdout: read its named stats and candidate-name files. markPairs/twoPass send BAM bytes to stdout unless out is supplied; capture.stdout is then binary BAM.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. makeStats produces no BAM stdout: read its named stats and candidate-name files. markPairs/twoPass send BAM bytes to stdout unless out is supplied; capture.stdout is then binary BAM."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-minMQ, -ci, -umt and -force: advanced model settings are outside the selected tasks. Native defaults are 1, 0.9973, 0.1 and false; markPairs reads settings from its stats file, overwriting these stored settings.",
          "Exact unmodeled native spellings: -minMQ, -ci, -umt, -force."
        ],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log.",
          "The declared generated-file glob collects BAM only, not the model stats file or .uniq_names.txt companion. In makeStats mode retrieve both files explicitly; preserve writable copies before markPairs consumes the names file."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_resolve.cpp"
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
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "make"
              },
              {
                "input": "mark"
              },
              {
                "input": "two_pass"
              },
              {
                "input": "stats_out"
              },
              {
                "input": "stats_in"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-mode",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "make"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "mark"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "two_pass"
                      }
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "make"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "mark"
                        }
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
                        "op": "emitted",
                        "ref": {
                          "input": "make"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "two_pass"
                        }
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
                        "op": "emitted",
                        "ref": {
                          "input": "mark"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "two_pass"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "Native requirement: one mode.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          },
          {
            "key": "make-needs-stats",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "stats_out"
              }
            },
            "doc": "Native requirement: make needs stats.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "make"
              }
            }
          },
          {
            "key": "mark-needs-stats",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "stats_in"
              }
            },
            "doc": "Native requirement: mark needs stats.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "mark"
              }
            }
          },
          {
            "key": "two-pass-needs-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "infile"
              }
            },
            "doc": "Native requirement: two pass needs file.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "two_pass"
              }
            }
          },
          {
            "key": "make-no-bam-output",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "out"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "compress"
                    }
                  }
                }
              ]
            },
            "doc": "Native requirement: make no bam output.",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "make"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read resolve help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "make",
            "label": "Prepare model files",
            "doc": "Use a BAM with consistent @RG/RG identifiers and paired-mate metadata. Supply infile, make=true and stats_out. No stdin. Preserve both model and names files for the next step. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "make"
              },
              {
                "input": "stats_out"
              },
              {
                "input": "help"
              },
              {
                "input": "stats_in"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "make"
              },
              {
                "input": "stats_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a BAM with consistent @RG/RG identifiers and paired-mate metadata. Supply infile, make=true and stats_out. No stdin. Preserve both model and names files for the next step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "make"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_out"
                    },
                    "value": "pairs.stats"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-make",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stats_out"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "stats_in"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "mark",
            "label": "Apply saved pairing models",
            "doc": "Use a BAM and writable copies of the matching model file plus .uniq_names.txt. Set mark=true and stats_in. The names sidecar is consumed/deleted; output BAM defaults to stdout. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "mark"
              },
              {
                "input": "stats_in"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "stats_out"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "mark"
              },
              {
                "input": "stats_in"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a BAM and writable copies of the matching model file plus .uniq_names.txt. Set mark=true and stats_in. The names sidecar is consumed/deleted; output BAM defaults to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mark"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.stats"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write a distinct named BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "mark"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.stats"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "resolved.bam"
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mark",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mark"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stats_in"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "stats_out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "two-pass",
            "label": "Prepare and apply models",
            "doc": "Supply a named seekable BAM and two_pass=true. No stdin is allowed. The temporary names list is created then removed; output BAM defaults to stdout. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "two_pass"
              },
              {
                "input": "out"
              },
              {
                "input": "stats_out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "stats_in"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "two_pass"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a named seekable BAM and two_pass=true. No stdin is allowed. The temporary names list is created then removed; output BAM defaults to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "two_pass"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "save-models",
                "doc": "Retain models and a named BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "two_pass"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_out"
                    },
                    "value": "pairs.stats"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "resolved.bam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-two-pass",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "two_pass"
                          },
                          "value": true
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "stats_in"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "make-stdin",
            "label": "Prepare models from incoming BAM",
            "doc": "Supply a finite BAM stream externally, make=true and stats_out. There is no infile. Preserve stats_out and its .uniq_names.txt companion. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "make"
              },
              {
                "input": "stats_out"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "stats_in"
              }
            ],
            "common": [
              {
                "input": "make"
              },
              {
                "input": "stats_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a finite BAM stream externally, make=true and stats_out. There is no infile. Preserve stats_out and its .uniq_names.txt companion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "make"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_out"
                    },
                    "value": "pairs.stats"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-make-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stats_out"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stats_in"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "mark-stdin",
            "label": "Mark an incoming BAM",
            "doc": "Supply a finite BAM stream and the matching writable model/names copies. Set mark=true and stats_in. The names file is deleted; BAM is written to stdout unless out is given. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "mark"
              },
              {
                "input": "stats_in"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "stats_out"
              }
            ],
            "common": [
              {
                "input": "mark"
              },
              {
                "input": "stats_in"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a finite BAM stream and the matching writable model/names copies. Set mark=true and stats_in. The names file is deleted; BAM is written to stdout unless out is given.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mark"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stats_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.stats"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mark-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mark"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stats_in"
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stats_out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output",
              "models"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. makeStats produces no BAM stdout: read its named stats and candidate-name files. markPairs/twoPass send BAM bytes to stdout unless out is supplied; capture.stdout is then binary BAM.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Estimate per-read-group orientation and fragment-length models, then rewrite proper-pair flags. Choose exactly one mode. makeStats writes a stats file AND a companion <stats>.uniq_names.txt; markPairs requires both from the same preparation and deletes the companion before opening the BAM output. Preserve originals and work on writable copies. twoPass reopens one named BAM and therefore cannot consume stdin. It removes its temporary candidate-name list. This heuristic uses header read groups, mate flags and coordinates; it is not a validation of alignment accuracy. Small synthetic examples only demonstrate file mechanics and can produce non-standard model warnings.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
          },
          {
            "key": "models",
            "label": "Pairing model files",
            "doc": "makeStats writes stats_out and stats_out.uniq_names.txt. markPairs reads stats_in and its companion, removes the companion, then writes BAM. twoPass optionally writes stats_out and removes its temporary names file. Inspect the raw model rows and BAM FLAG/TLEN/RG; warnings and successful completion do not establish scientific correctness.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
    },
    {
      "id": "#revert",
      "class": "CommandLineTool",
      "label": "BamTools revert",
      "doc": "Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "revert"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read revert help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native reads one BAM stream from stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "compress",
          "label": "Compress BAM stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-forceCompression"
          },
          "doc": "Purpose: Use compressed BAM blocks when writing BAM to stdout.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Native stdout uses uncompressed BAM blocks; named files are compressed.\nConditions: Do not mistake uncompressed BAM blocks for SAM text.\nExample: Enable -forceCompression.",
          "taffish:cli": {
            "origin": "local",
            "short": "-forceCompression"
          }
        },
        {
          "id": "keep_duplicate",
          "label": "Retain duplicate marks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-keepDuplicate"
          },
          "doc": "Purpose: Keep existing duplicate flags.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Clear the duplicate bit on every record.\nConditions: No additional known condition.\nExample: Enable -keepDuplicate.",
          "taffish:cli": {
            "origin": "local",
            "short": "-keepDuplicate"
          }
        },
        {
          "id": "keep_qualities",
          "label": "Retain current qualities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-keepQualities"
          },
          "doc": "Purpose: Keep QUAL and the OQ tag as they are.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Replace QUAL from OQ when present and remove OQ; records without OQ retain their qualities.\nConditions: No additional known condition.\nExample: Enable -keepQualities.",
          "taffish:cli": {
            "origin": "local",
            "short": "-keepQualities"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_revert.cpp"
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
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "keep_duplicate"
              },
              {
                "input": "keep_qualities"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read revert help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run revert on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "keep_duplicate"
              },
              {
                "input": "keep_qualities"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "preserve",
                "doc": "Keep both duplicate marks and current qualities; write compressed BAM stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "keep_duplicate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "keep_qualities"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "compress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run revert on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "compress"
              },
              {
                "input": "keep_duplicate"
              },
              {
                "input": "keep_qualities"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Write a new BAM with duplicate flags cleared and, where present, base qualities replaced by OQ and the OQ tag removed. Optional switches preserve either component. This does not realign records, restore discarded reads or reset all tags. Inspect the original/output SAM flag, QUAL and OQ fields rather than only the record count.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
      "id": "#sort",
      "class": "CommandLineTool",
      "label": "BamTools sort",
      "doc": "Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "sort"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read sort help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native reads one BAM stream from stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "out",
          "label": "Output pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected result to a named file.\nValue: A new writable output pathname as text; its parent must exist.\nIf omitted: Write the main result to stdout. No automatic suffix is added.\nConditions: Existing output can be truncated; use a path distinct from every input. A failed operation can leave an empty or partial file.\nExample: result.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        },
        {
          "id": "byname",
          "label": "Query-name order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-byname"
          },
          "doc": "Purpose: Order output by alignment name and mark SO:queryname.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Sort by coordinate and mark SO:coordinate.\nConditions: A name-sorted file cannot be used as a coordinate-indexed file without re-sorting.\nExample: Enable -byname.",
          "taffish:cli": {
            "origin": "local",
            "short": "-byname"
          }
        },
        {
          "id": "chunk",
          "label": "Alignments per temporary chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-n"
          },
          "doc": "Purpose: Bound the number of alignments buffered for each sort run.\nValue: A positive alignment count, not bytes or MB.\nIf omitted: Native limit is 500000 records.\nConditions: This is not a measured memory ceiling. Temp files are written next to the input-derived prefix; use a writable isolated scratch copy.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "generated",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files in the working directory",
          "doc": "Optional matching files only; glob matches do not validate content or completeness. Custom names and locations may require explicit retrieval.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-mem: advertised as a memory limit, but MaxBufferMemory is not consulted by the sorting implementation; it is deliberately not offered as a working limit.",
          "Exact unmodeled native spellings: -mem."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_sort.cpp"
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
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "byname"
              },
              {
                "input": "chunk"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read sort help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run sort on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. This sort form requires any explicit chunk count > 0.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "out"
              },
              {
                "input": "byname"
              },
              {
                "input": "chunk"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use a distinct named output in a writable working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "result.bam"
                  }
                ]
              },
              {
                "key": "name-order",
                "doc": "Use writable scratch input, query-name ordering and two records per temporary chunk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "byname"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "chunk"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "names.bam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "chunk"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "chunk"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run sort on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. This sort form requires any explicit chunk count > 0.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "byname"
              },
              {
                "input": "chunk"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile absent; this interface does not automatically connect a CWL input file to stdin. Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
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
                              "input": "chunk"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "chunk"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named_output"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Analysis sends BAM bytes to stdout when out is omitted; do not treat capture.stdout as a text log. A named output normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "named_output",
            "label": "Named output",
            "doc": "When out is supplied, inspect that exact pathname and stderr. Sort alignment records by coordinate (default) or query name. The output header sort order changes accordingly; no index is produced. The implementation chunks by alignment count, not the advertised -mem limit. Temporary names are based on the input path before its first .bam plus .sort.temp.N; stdin uses .sort.temp.N in the working directory. Use a writable scratch copy and an isolated directory, since concurrent calls can collide. Temporary files are removed after successful merge but can remain after failure. Ordinary read-only CWL staging is insufficient for writing input-adjacent temporary chunks.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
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
    },
    {
      "id": "#split",
      "class": "CommandLineTool",
      "label": "BamTools split",
      "doc": "Partition alignments by mapped status, paired status, reference or a tag value. Select one property in the form. Native multiple-mode calls use priority mapped, paired, reference, tag, rather than rejecting them. Tag splitting silently omits records lacking the chosen tag and may create no files while returning 0. Reference/tag strings enter filenames without sanitization; inspect values, avoid path separators and collisions, and choose an isolated writable output stub. This is record partitioning, not separation of biological samples inferred from filenames. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "split"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read split help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Native reads one BAM stream from stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. This command has one input-file slot; it does not merge repeated -in values.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "stub",
          "label": "Output filename stub",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-stub",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the prefix used for every partition.\nValue: A writable pathname prefix as text; its parent must exist.\nIf omitted: Use the input filename without its extension; stdin with no stub gets a timestamp.\nConditions: Use an isolated directory and distinct prefix. Generated names also contain unsanitized reference/tag text. The selected tasks require an explicit stub.\nExample: parts",
          "taffish:cli": {
            "origin": "local",
            "short": "-stub"
          }
        },
        {
          "id": "mapped",
          "label": "Split by mapped",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-mapped"
          },
          "doc": "Purpose: Select the mapped partitioning scheme.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This scheme is not selected.\nConditions: Choose one scheme in the form; native priority is mapped, paired, reference, tag.\nExample: Enable -mapped.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mapped"
          }
        },
        {
          "id": "paired",
          "label": "Split by paired",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-paired"
          },
          "doc": "Purpose: Select the paired partitioning scheme.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This scheme is not selected.\nConditions: Choose one scheme in the form; native priority is mapped, paired, reference, tag.\nExample: Enable -paired.",
          "taffish:cli": {
            "origin": "local",
            "short": "-paired"
          }
        },
        {
          "id": "reference",
          "label": "Split by reference",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-reference"
          },
          "doc": "Purpose: Select the reference partitioning scheme.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: This scheme is not selected.\nConditions: Choose one scheme in the form; native priority is mapped, paired, reference, tag.\nExample: Enable -reference.",
          "taffish:cli": {
            "origin": "local",
            "short": "-reference"
          }
        },
        {
          "id": "tag",
          "label": "Tag used for partitioning",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "-tag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Group records by values of one BAM tag.\nValue: A two-character auxiliary tag, such as RG.\nIf omitted: No tag partitioning is selected.\nConditions: Records missing this tag are silently omitted. Inspect values for filename safety and collisions. The same tag must have compatible types across records.\nExample: RG",
          "taffish:cli": {
            "origin": "local",
            "short": "-tag"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal splitting produces partition BAM files rather than a stdout report. Read the generated names and contents; empty stdout or no output files is not proof of complete partitioning.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "parts",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Partition files",
          "doc": "Only matching output BAMs in the working directory or one immediate subdirectory. No matched files does not establish successful partitioning.",
          "outputBinding": {
            "glob": [
              "*.bam",
              "*/*.bam"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal splitting produces partition BAM files rather than a stdout report. Read the generated names and contents; empty stdout or no output files is not proof of complete partitioning."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-refPrefix, -tagPrefix and -tagListDelim: advanced generated-name controls are outside this form.",
          "Exact unmodeled native spellings: -refPrefix, -tagPrefix, -tagListDelim."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_split.cpp"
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
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "mapped"
              },
              {
                "input": "paired"
              },
              {
                "input": "reference"
              },
              {
                "input": "tag"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read split help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "mapped",
            "label": "Partition by mapped",
            "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "mapped"
              },
              {
                "input": "help"
              },
              {
                "input": "paired"
              },
              {
                "input": "reference"
              },
              {
                "input": "tag"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "stub"
                    },
                    "value": "parts"
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mapped",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stub"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": true
                        }
                      ]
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
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tag"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "partitions"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "paired",
            "label": "Partition by paired",
            "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "paired"
              },
              {
                "input": "help"
              },
              {
                "input": "mapped"
              },
              {
                "input": "reference"
              },
              {
                "input": "tag"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "paired"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "stub"
                    },
                    "value": "parts"
                  },
                  {
                    "ref": {
                      "input": "paired"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stub"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "paired"
                          },
                          "value": true
                        }
                      ]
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
                          "input": "mapped"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tag"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "partitions"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "reference",
            "label": "Partition by reference",
            "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "reference"
              },
              {
                "input": "help"
              },
              {
                "input": "mapped"
              },
              {
                "input": "paired"
              },
              {
                "input": "tag"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "stub"
                    },
                    "value": "parts"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": true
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stub"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "reference"
                          },
                          "value": true
                        }
                      ]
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
                          "input": "mapped"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tag"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "partitions"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "tag",
            "label": "Partition by tag",
            "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "tag"
              },
              {
                "input": "help"
              },
              {
                "input": "mapped"
              },
              {
                "input": "paired"
              },
              {
                "input": "reference"
              }
            ],
            "common": [
              {
                "input": "infile"
              },
              {
                "input": "stub"
              },
              {
                "input": "tag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one BAM, give an explicit output stub and select this property only. Stdin is unused. Inspect the generated partition BAMs and omissions described by this entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "stub"
                    },
                    "value": "parts"
                  },
                  {
                    "ref": {
                      "input": "tag"
                    },
                    "value": "RG"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tag",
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
                            "input": "infile"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stub"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "tag"
                          }
                        }
                      ]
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
                          "input": "mapped"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "partitions"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Partition an incoming BAM",
            "doc": "Supply a finite BAM stream externally, stub=parts and mapped=true. No infile is set. Inspect parts.MAPPED.bam and parts.UNMAPPED.bam for classes actually present. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "stub"
              },
              {
                "input": "mapped"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "paired"
              },
              {
                "input": "reference"
              },
              {
                "input": "tag"
              }
            ],
            "common": [
              {
                "input": "stub"
              },
              {
                "input": "mapped"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a finite BAM stream externally, stub=parts and mapped=true. No infile is set. Inspect parts.MAPPED.bam and parts.UNMAPPED.bam for classes actually present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stub"
                    },
                    "value": "parts"
                  },
                  {
                    "ref": {
                      "input": "mapped"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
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
                            "input": "stub"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mapped"
                          },
                          "value": true
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paired"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "reference"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "tag"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "partitions"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. Normal splitting produces partition BAM files rather than a stdout report. Read the generated names and contents; empty stdout or no output files is not proof of complete partitioning.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "partitions",
            "label": "Partition BAM files",
            "doc": "Mapped/paired modes generate observed .MAPPED/.UNMAPPED or .PAIRED_END/.SINGLE_END classes. Reference uses .REF_<name>, including unmapped; tag uses .TAG_<tag>_<value>. Each is appended to stub and .bam. Zero files is possible. Check record counts against the original BAM, especially missing tags.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
    },
    {
      "id": "#stats",
      "class": "CommandLineTool",
      "label": "BamTools stats",
      "doc": "Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report. Resource paths must exist in the backend namespace. File-list contents and adjacent resources are not automatically mounted or rewritten by CWL. All fields are optional at CWL type level for alternate tasks; the selected form rules and native prerequisites still apply. No CWL defaults are inserted. The fixed word encoder handles ordinary single-line paths and text; rejected shell-control characters remain available through manual native CLI, not generated forms. Stdout is captured to capture.stdout by a CWL runner; external stdin contexts are documented without an automatic redirect. Evidence includes fixed ARM64 program observations on artificial records. AMD64, real three-backend lifecycle, GUI and scientific acceptance were not tested.",
      "baseCommand": [
        "taf-bamtools",
        "bamtools",
        "stats"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read stats help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Inspect this subcommand without opening BAM inputs.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "infile",
          "label": "Input BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one BAM alignment file.\nValue: An existing BAM, not SAM or FASTQ; name such as panel.bam.\nIf omitted: Read files from -list when supplied; otherwise native stdin.\nConditions: Preserve reference/header compatibility. Keep output paths distinct from this input. The form offers one -in; native repeated inputs are described in the coverage gap.\nExample: panel.bam",
          "taffish:cli": {
            "origin": "local",
            "short": "-in"
          }
        },
        {
          "id": "filelist",
          "label": "BAM path list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read BAM paths from a text list.\nValue: One backend-visible BAM path per line, without quotes, headers or blank lines. Relative lines resolve from the process working directory, not from the list directory.\nIf omitted: Use -in or, if neither input selector is supplied, stdin.\nConditions: Listed BAMs and indexes are external resources; CWL does not discover/stage list contents. Duplicate paths duplicate records. Native -in plus -list appends inputs; selected tasks keep them separate.\nExample: inputs.list containing panel1.bam and panel2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-list"
          }
        },
        {
          "id": "insert",
          "label": "Insert-length summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-insert"
          },
          "doc": "Purpose: Append mean and median of absolute nonzero TLEN on paired first-mate records.\nValue: A no-value switch; true emits the option and false/null emit nothing.\nIf omitted: Print the flag summary only.\nConditions: No mapped/proper/primary filtering is applied. Duplicated alignments or repeated files affect the denominator; values are absent if there are no eligible records.\nExample: Enable -insert.",
          "taffish:cli": {
            "origin": "local",
            "short": "-insert"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The raw human-readable flag report and optional insert-length summary go to stdout/capture.stdout. Keep this original report together with the source BAM/SAM fields; percentages and record counts have the denominators described above.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native BAM bytes when input selectors are omitted. Named stdin tasks require an external finite stream; no pipe is created by the form. "
        },
        "stdout": {
          "role": "mixed",
          "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The raw human-readable flag report and optional insert-length summary go to stdout/capture.stdout. Keep this original report together with the source BAM/SAM fields; percentages and record counts have the denominators described above."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated -in occurrences and mixing -in with -list are native features. This form models one -in or a file list, not a repeating-flag array; fixed profile encoding only prefixes an array once."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools_stats.cpp"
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
                "input": "infile"
              },
              {
                "input": "filelist"
              },
              {
                "input": "insert"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read stats help",
            "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout. This native help command prints usage and exits with status 1. A CWL runner can report failure for this help query.",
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
                "doc": "Inspect this subcommand without opening BAM inputs. No data or stdin; help is stdout.",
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
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "file",
            "label": "Run stats on file input",
            "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "infile"
              },
              {
                "input": "insert"
              },
              {
                "input": "help"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [
              {
                "input": "infile"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing BAM. Set the stated minimum values explicitly. Stdin is unused. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  }
                ]
              },
              {
                "key": "insert-lengths",
                "doc": "Append the flag-based absolute TLEN summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "infile"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "insert"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "infile"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "list",
            "label": "Run stats on list input",
            "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "filelist"
              },
              {
                "input": "insert"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              }
            ],
            "common": [
              {
                "input": "filelist"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared newline list of compatible backend-visible BAM paths. Set the stated minimum values explicitly. Stdin is unused. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  }
                ]
              },
              {
                "key": "insert-lengths",
                "doc": "Append the flag-based absolute TLEN summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "filelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "inputs.list"
                    }
                  },
                  {
                    "ref": {
                      "input": "insert"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filelist"
                      }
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "stdin",
            "label": "Run stats on incoming BAM",
            "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report. Other listed controls may be constrained off by this scenario; the inputs list itself is not an allowlist. ",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller must supply one finite BAM byte stream on stdin. This context describes a prerequisite; it does not create a pipe or a CWL stdin redirection."
            },
            "inputs": [
              {
                "input": "insert"
              },
              {
                "input": "help"
              },
              {
                "input": "infile"
              },
              {
                "input": "filelist"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one finite BAM byte stream from the caller. Leave infile and filelist absent; this interface does not automatically connect a CWL input file to stdin. Summarize alignment flags. Total reads is the number of records, including secondary/supplementary alignments, duplicates and unmapped records. Most percentages divide by total records; proper-pairs, both-pairs-mapped and singletons divide by paired-end RECORDS, not pair count. Strand counts include unmapped records according to their flags. Empty BAM yields total 0 and nan percentages. Optional insert summary uses abs(TLEN) of paired first-mate records with nonzero TLEN, without requiring mapped/proper/primary status. Inspect the original BAM, or its SAM QNAME/FLAG/RNAME/POS/MAPQ/CIGAR/RNEXT/PNEXT/TLEN columns, alongside the raw stdout report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/panel.bam (finite BAM byte stream supplied by the caller)"
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "infile"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "filelist"
                            }
                          }
                        }
                      ]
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
                        "op": "defined",
                        "ref": {
                          "input": "infile"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "filelist"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the task inputs and honor its explicit mode/input selection constraints. These restrictions describe this scenario, not a global native CLI prohibition.",
                "evidence": [
                  "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
                  "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
                  "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Subcommand help is text on stdout and normally exits 1 in this fixed program, including the help COMMAND alias; this is not an analysis failure. Option-parser errors are also stdout text. The raw human-readable flag report and optional insert-length summary go to stdout/capture.stdout. Keep this original report together with the source BAM/SAM fields; percentages and record counts have the denominators described above.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr as well as stdout and exit status. A zero exit can accompany omitted/partial results; the documented native failures are retained.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/pezmaster31/bamtools/blob/7e5c183cdf37a6ab216402b26c07296807416472/src/toolkit/bamtools.cpp",
              "https://ghcr.io/v2/taffish/bamtools/manifests/sha256:f0483f66a54c34ba3ec330bfa68b1c806ca91a5057db90b1cacef27ae762d62f"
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
    },
    {
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the package help",
      "doc": "Invoke taf-bamtools --help with an empty CWL job. Read the help text shipped with bamtools 2.5.3-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-bamtools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the help text shipped with bamtools 2.5.3-r1 in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the help text shipped with bamtools 2.5.3-r1 in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed launcher handles --help before invoking the App.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --help."
          ],
          "evidence": "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Read the package help",
            "doc": "Invoke taf-bamtools --help with an empty CWL job. Read the help text shipped with bamtools 2.5.3-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with bamtools 2.5.3-r1 in capture.stdout.",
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
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with bamtools 2.5.3-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the package version",
      "doc": "Invoke taf-bamtools --version with an empty CWL job. Read the TAFFISH package identity for 2.5.3-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-bamtools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 2.5.3-r1 in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the TAFFISH package identity for 2.5.3-r1 in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed launcher handles --version before invoking the App.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --version."
          ],
          "evidence": "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Read the package version",
            "doc": "Invoke taf-bamtools --version with an empty CWL job. Read the TAFFISH package identity for 2.5.3-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 2.5.3-r1 in capture.stdout.",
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
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 2.5.3-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Print the generated launcher script",
      "doc": "Invoke taf-bamtools --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-bamtools",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the generated shell script for the default invocation in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the generated shell script for the default invocation in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Optional native invocation arguments after --compile can be supplied on the command line. The CWL example prints the script for the default invocation."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed launcher handles --compile before invoking the App."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --compile."
          ],
          "evidence": "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Print the generated launcher script",
            "doc": "Invoke taf-bamtools --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
                "doc": "Submit {} and read the generated shell script for the default invocation in capture.stdout.",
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
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the generated shell script for the default invocation in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/docs/help.md",
              "https://github.com/taffish/bamtools/blob/580ad7aa5e1e66b0eba2f075758195746db56b6f/target/taf-bamtools-v2.5.3-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    }
  ]
}
