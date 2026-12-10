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
  "taffish:entryBasis": "The fixed package provides one upstream program, Cutadapt 5.2, and its python -m cutadapt module alias. The executable, option-leading and finite-stdin forms below call that same program. Three host queries are separate. The tagged launcher and pinned linux/arm64 image were checked.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cutadapt",
    "name": "cutadapt",
    "version": "5.2-r1",
    "command": "taf-cutadapt"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Cutadapt operation",
      "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata.",
      "baseCommand": [
        "taf-cutadapt",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata.",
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
          "role": "data",
          "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host diagnostics on stderr if the package query fails."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#cutadapt",
            "#stdin",
            "#stdin-mate",
            "#module",
            "#default",
            "#package-version",
            "#compile-preview"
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
            "key": "show",
            "label": "Choose a Cutadapt operation",
            "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata.",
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
                "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata.",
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
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the package help and select a data or query form. Use cutadapt for the full option inventory, stdin for streaming, and the package-version or compile-preview forms for TAFFISH metadata.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host diagnostics on stderr if the package query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/help/stdout"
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
      "label": "Read the TAFFISH package identity",
      "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2.",
      "baseCommand": [
        "taf-cutadapt",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2.",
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
          "role": "data",
          "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host diagnostics on stderr if the package query fails."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Read the TAFFISH package identity",
            "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2.",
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
                "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2.",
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
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Show the packaged name, complete version 5.2-r1 and repository on stdout. The host also accepts -v. The underlying Cutadapt version is 5.2.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host diagnostics on stderr if the package query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/version/stdout"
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
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the packaged command",
      "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation.",
      "baseCommand": [
        "taf-cutadapt",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation.",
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
          "role": "data",
          "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read host diagnostics on stderr if the package query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This form previews the default. At the terminal --compile can also take native words."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
            "key": "show",
            "label": "Preview the packaged command",
            "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation.",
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
                "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation.",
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
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/compile/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read generated launcher code on stdout. No reads are opened. This form previews the default. At the terminal append cutadapt and its arguments to preview a specific operation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/compile/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read host diagnostics on stderr if the package query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/host-01/compile/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      }
    },
    {
      "id": "#cutadapt",
      "class": "CommandLineTool",
      "label": "Trim, filter and demultiplex sequence reads",
      "doc": "Choose named single or paired FASTA/FASTQ, quality trimming, length filtering, adapter actions or demultiplexing. R1 and R2 order matters. For single-end data, omitting -o sends sequence records to stdout and the report to stderr. Start with cutadapt explicitly for a filename-first invocation. Write into a fresh directory and give inputs, sequence outputs and reports distinct paths. Existing output files may be replaced, and the native duplicate-path check covers only some options.",
      "baseCommand": [
        "taf-cutadapt",
        "cutadapt"
      ],
      "inputs": [
        {
          "id": "native_help",
          "label": "Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "prefix": "-h"
          },
          "doc": "Purpose: Print Cutadapt's usage and option groups to stdout and exit.\nValue: A switch taking no argument. Equivalent spelling: --help.\nIf omitted: Continue with the selected data operation.\nConditions: No reads are required. The host's bare --help shows the package page.\nExample: Enable native help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "native_version",
          "label": "Read upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream release number to stdout and exit.\nValue: A switch taking no argument.\nIf omitted: Continue parsing the data operation.\nConditions: No reads are required. The packaged wrapper version includes -r1.\nExample: Enable native version to read 5.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "debug",
          "label": "Show diagnostic logging",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--debug"
          },
          "doc": "Purpose: Emit detailed processing and matching messages. A second occurrence also enables alignment matrices.\nValue: A switch taking no argument.\nIf omitted: Use the ordinary status and summary reporting level.\nConditions: Logs can be much larger with a second occurrence.\nExample: Enable debug on the four-read example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "debug_again",
          "label": "Repeat the debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--debug"
          },
          "doc": "Purpose: Emit the native debug switch a second time, enabling alignment matrices when ordinary debug is also selected.\nValue: A switch taking no argument.\nIf omitted: Only the selected ordinary debug level applies.\nConditions: Alone this emits one copy and gives the ordinary debug level.\nExample: Enable both debug switches for a tiny input.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "cores",
          "label": "Worker cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-j"
          },
          "doc": "Purpose: Select the number of processing cores for this run.\nValue: A nonnegative integer count. Zero detects available cores. Equivalent spelling: --cores.\nIf omitted: Use one processing core.\nConditions: Compression threads and effective CPU availability also depend on the runtime.\nExample: 2 processes the paired fixture with two cores.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j",
            "long": "--cores"
          }
        },
        {
          "id": "back",
          "label": "R1 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for this 3-prime adapter in a single read or R1 and trim from the match through the end.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --adapter.\nIf omitted: Skip this 3-prime specification.\nConditions: A trailing $ anchors a match to the read end.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--adapter"
          }
        },
        {
          "id": "front",
          "label": "R1 5-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for a 5-prime adapter in a single read or R1 and trim the match and upstream sequence.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --front.\nIf omitted: Skip this 5-prime specification.\nConditions: A leading ^ anchors the adapter at the beginning. A name before = identifies a demultiplexed bin.\nExample: A=^AAA",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--front"
          }
        },
        {
          "id": "anywhere",
          "label": "R1 adapter at either end",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Trim the matching end of a read when the side of attachment is unknown.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --anywhere.\nIf omitted: Skip this either-end specification.\nConditions: A match covering the beginning uses the 5-prime behavior. Other matches use the 3-prime behavior.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--anywhere"
          }
        },
        {
          "id": "error_rate",
          "label": "Adapter alignment error allowance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-e"
          },
          "doc": "Purpose: Set the match error tolerance for the overlapping portion of an adapter.\nValue: A number from 0 up to 1 exclusive is an error fraction. An integer of at least 1 denotes errors for the full adapter. Equivalent spellings: --error-rate, --errors.\nIf omitted: Use 0.1 errors per aligned base.\nConditions: Short overlaps may permit fewer errors. Per-adapter native parameters can override the global setting.\nExample: 0.05",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--error-rate"
          }
        },
        {
          "id": "no_indels",
          "label": "Allow substitution errors only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--no-indels"
          },
          "doc": "Purpose: Exclude insertions and deletions from adapter alignments.\nValue: A switch taking no argument.\nIf omitted: Allow mismatches, insertions and deletions.\nConditions: Applies to adapter searches.\nExample: Enable no-indels with an error fraction of 0.05.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-indels"
          }
        },
        {
          "id": "times",
          "label": "Adapter search rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-n"
          },
          "doc": "Purpose: Search and apply the selected adapter action repeatedly on one read.\nValue: Integer maximum number of rounds. Equivalent spelling: --times.\nIf omitted: Perform one round.\nConditions: Retain and crop support one round. Paired-adapter matching requires one round.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-n",
            "long": "--times"
          }
        },
        {
          "id": "overlap",
          "label": "Minimum overlap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-O"
          },
          "doc": "Purpose: Require at least this many aligned bases before accepting an ordinary adapter match.\nValue: Integer number of bases, at least 1. Equivalent spelling: --overlap.\nIf omitted: Use a minimum overlap of 3 bases.\nConditions: Anchored adapters require the complete adapter.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-O",
            "long": "--overlap"
          }
        },
        {
          "id": "read_wildcards",
          "label": "Interpret read wildcards",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--match-read-wildcards"
          },
          "doc": "Purpose: Interpret IUPAC ambiguity codes when they occur in input reads.\nValue: A switch taking no argument.\nIf omitted: Treat read characters literally during matching.\nConditions: Use with adapter matching.\nExample: Enable read wildcards for an ambiguity-coded read set.",
          "taffish:cli": {
            "origin": "local",
            "long": "--match-read-wildcards"
          }
        },
        {
          "id": "literal_adapters",
          "label": "Treat adapter wildcards literally",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-N"
          },
          "doc": "Purpose: Disable IUPAC wildcard matching for the supplied adapters.\nValue: A switch taking no argument. Equivalent spelling: --no-match-adapter-wildcards.\nIf omitted: Interpret IUPAC wildcards in adapters.\nConditions: These settings for adapter symbols and read symbols are independent.\nExample: Enable literal adapters with the concrete adapter TTAGGC.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N",
            "long": "--no-match-adapter-wildcards"
          }
        },
        {
          "id": "action",
          "label": "Action on a match",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "trim",
                "retain",
                "mask",
                "lowercase",
                "crop",
                "none"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--action"
          },
          "doc": "Purpose: Choose how a matched region changes the emitted read.\nValue: trim removes the adapter and flank, retain keeps the adapter, mask writes N, lowercase changes case, crop keeps the matching part, and none preserves sequence while counting hits.\nIf omitted: Use trim.\nConditions: Retain and crop with adapter cutting support a single round.\nExample: mask",
          "taffish:cli": {
            "origin": "local",
            "long": "--action"
          }
        },
        {
          "id": "revcomp",
          "label": "Check both orientations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--rc"
          },
          "doc": "Purpose: Compare the two orientations. In single-end mode a winning reverse complement is emitted. In paired mode the program compares the original and swapped mate order.\nValue: A switch taking no argument. Equivalent spelling: --revcomp.\nIf omitted: Check the given orientation only.\nConditions: The default name carries an rc suffix for a changed orientation. A rename template changes that naming behavior. Incompatible with pair-adapters.\nExample: Enable revcomp on mixed.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rc"
          }
        },
        {
          "id": "cut",
          "label": "R1 unconditional cut",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-u"
          },
          "doc": "Purpose: Remove bases before quality and adapter trimming from the single read or R1.\nValue: Signed integer length. Positive cuts from the beginning, negative from the end, zero leaves the read intact. Equivalent spelling: --cut.\nIf omitted: Apply no fixed cut to this mate.\nConditions: Use at most twice, with opposite ends for two nonzero cuts.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-u",
            "long": "--cut"
          }
        },
        {
          "id": "cut_again",
          "label": "Second R1 cut",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-u"
          },
          "doc": "Purpose: Clip the other end with another occurrence of the same native switch.\nValue: Signed length in bases. Positive clips the beginning, negative clips the end.\nIf omitted: Only the other supplied cuts run.\nConditions: Two nonzero cuts on the same mate must have different signs. Each switch operates before adapter trimming.\nExample: -2 removes two bases at the end.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "nextseq",
          "label": "NextSeq 3-prime trimming",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--nextseq-trim"
          },
          "doc": "Purpose: Trim low-quality tails while accounting for dark cycles that appear as high-quality G calls.\nValue: Numeric Phred cutoff at the 3-prime end.\nIf omitted: Skip this chemistry-specific trimming step.\nConditions: Supply reads with quality values. In paired data it applies to both ends.\nExample: 20",
          "taffish:cli": {
            "origin": "local",
            "long": "--nextseq-trim"
          }
        },
        {
          "id": "quality",
          "label": "Quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Trim low-quality ends before the adapter search.\nValue: One 3-prime Phred cutoff or two comma-separated cutoffs in 5-prime,3-prime order. Equivalent spelling: --quality-cutoff.\nIf omitted: Apply no ordinary quality trimming to R1. R2 inherits R1 unless -Q is supplied.\nConditions: Input must carry suitable quality scores. Zero disables trimming at the specified end.\nExample: 10,20",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quality-cutoff"
          }
        },
        {
          "id": "quality_base",
          "label": "FASTQ quality offset",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--quality-base"
          },
          "doc": "Purpose: Decode ASCII quality characters using the supplied offset.\nValue: Integer encoding offset, normally 33 or 64 for older Illumina files.\nIf omitted: Decode with Phred+33.\nConditions: Pick the offset of the actual data. It affects quality-based processing.\nExample: 64 for offset.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quality-base"
          }
        },
        {
          "id": "poly_a",
          "label": "Trim poly-A tails",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--poly-a"
          },
          "doc": "Purpose: Trim a terminal poly-A stretch after adapter processing. In paired data trim poly-A from R1 and a poly-T head from R2.\nValue: A switch taking no argument.\nIf omitted: Skip this tail-trimming step.\nConditions: A short internal stretch may remain. Read poly_a_trimmed fields in JSON.\nExample: Enable poly-a on polya.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly-a"
          }
        },
        {
          "id": "length",
          "label": "Length after adapter trimming",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--length"
          },
          "doc": "Purpose: Shorten a read to an absolute number of bases after earlier trimming.\nValue: Signed base count. Positive retains the prefix, negative retains the suffix, zero produces an empty read. Equivalent spelling: -l.\nIf omitted: No fixed output length for R1. R2 follows R1 when -L is absent.\nConditions: Shorter input records are not padded.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--length",
            "short": "-l"
          }
        },
        {
          "id": "trim_n",
          "label": "Trim terminal N bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 63,
            "prefix": "--trim-n"
          },
          "doc": "Purpose: Remove runs of N at either end after the preceding read modifications.\nValue: A switch taking no argument.\nIf omitted: Retain terminal Ns at this step.\nConditions: Internal Ns remain. Filtering on N content is a separate operation.\nExample: Enable trim-n for ambiguous.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim-n"
          }
        },
        {
          "id": "length_tag",
          "label": "Update a length in the header",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "--length-tag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace the decimal length after the supplied tag in a read description with the new length.\nValue: A literal identifying prefix such as length=.\nIf omitted: Leave existing length tags alone.\nConditions: The header must contain the tag followed by digits for a substitution.\nExample: length=",
          "taffish:cli": {
            "origin": "local",
            "long": "--length-tag"
          }
        },
        {
          "id": "strip_suffix",
          "label": "Remove a name suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 69,
            "prefix": "--strip-suffix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Strip the specified suffix from the end of the read name when present.\nValue: Literal suffix text. Give additional occurrences in execution order.\nIf omitted: Leave the read name unchanged at this step.\nConditions: Applied before adding a prefix or suffix.\nExample: .old",
          "taffish:cli": {
            "origin": "local",
            "long": "--strip-suffix"
          }
        },
        {
          "id": "prefix",
          "label": "Prefix read names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 72,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Add text to the beginning of the read name.\nValue: Literal text, with {name} available for the matched adapter name. Equivalent spelling: --prefix.\nIf omitted: Add no prefix.\nConditions: A nonempty prefix conflicts with --rename.\nExample: lane_",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--prefix"
          }
        },
        {
          "id": "suffix",
          "label": "Suffix read names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 75,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append text to read names.\nValue: Literal text optionally containing {name}. Equivalent spelling: --suffix.\nIf omitted: Add no suffix.\nConditions: A nonempty suffix conflicts with --rename.\nExample: _done",
          "taffish:cli": {
            "origin": "local",
            "short": "-y",
            "long": "--suffix"
          }
        },
        {
          "id": "rename",
          "label": "Replace read headers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 78,
            "prefix": "--rename",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Construct the output header with the native rename template.\nValue: Text using fields such as {id}, {header}, and {adapter_name}.\nIf omitted: Preserve names apart from other selected name modifications.\nConditions: Cannot be combined with nonempty --prefix or --suffix. Paired headers must still describe matching mates.\nExample: {id}_{adapter_name}",
          "taffish:cli": {
            "origin": "local",
            "long": "--rename"
          }
        },
        {
          "id": "zero_cap",
          "label": "Cap negative qualities at zero",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 81,
            "prefix": "--zero-cap"
          },
          "doc": "Purpose: Change negative decoded quality scores to zero and encode them with the selected quality offset.\nValue: A switch taking no argument. Equivalent spelling: -z.\nIf omitted: Preserve quality scores at this step.\nConditions: Choose the correct FASTQ quality offset.\nExample: Enable zero-cap with offset 64.",
          "taffish:cli": {
            "origin": "local",
            "long": "--zero-cap",
            "short": "-z"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 84,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads shorter than the cutoff or route them to the short-output files.\nValue: A base count. Paired data also accept R1:R2, R1:, or :R2 as one argument. Equivalent spelling: --minimum-length.\nIf omitted: Apply no lower length filter.\nConditions: With one cutoff, it applies to both mates. Pair-filter governs which failing mates remove a pair.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-m",
            "long": "--minimum-length"
          }
        },
        {
          "id": "maximum",
          "label": "Maximum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 87,
            "prefix": "-M",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads longer than the cutoff or write them to the long-output files.\nValue: A base count or paired R1:R2, R1:, or :R2. Equivalent spelling: --maximum-length.\nIf omitted: Apply no upper length filter.\nConditions: Single-end data take one cutoff.\nExample: 7:6 on paired input.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--maximum-length"
          }
        },
        {
          "id": "max_n",
          "label": "Allowed N content",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--max-n"
          },
          "doc": "Purpose: Filter reads with more ambiguous N bases than the threshold after trimming.\nValue: Nonnegative number. Below 1 it is a fraction of length, from 1 upward it is a count.\nIf omitted: Do not filter by N content.\nConditions: A value of 0 allows zero Ns.\nExample: 0.4",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-n"
          }
        },
        {
          "id": "max_ee",
          "label": "Maximum expected errors",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 93,
            "prefix": "--max-expected-errors"
          },
          "doc": "Purpose: Filter reads whose expected number of errors exceeds the cutoff computed from their quality values.\nValue: Numeric expected error count per read. Equivalent spelling: --max-ee.\nIf omitted: Do not apply this filter.\nConditions: Cutadapt warns and skips this filter on input without quality values.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-expected-errors"
          }
        },
        {
          "id": "max_aer",
          "label": "Maximum average error rate",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 96,
            "prefix": "--max-average-error-rate"
          },
          "doc": "Purpose: Filter by expected errors divided by the processed read length.\nValue: Numeric fraction strictly between 0 and 1 when used on quality-bearing input. Equivalent spelling: --max-aer.\nIf omitted: Do not apply this filter.\nConditions: Empty reads pass. Input without qualities causes a warning and skips the filter. In 5.2 the filtered JSON object has no counter for this criterion. Compare the input and output read counts and FASTQ identifiers.\nExample: 0.05",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-average-error-rate"
          }
        },
        {
          "id": "discard_matched",
          "label": "Keep reads without adapter matches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 99,
            "prefix": "--discard-trimmed"
          },
          "doc": "Purpose: Filter reads for which adapter matching succeeded.\nValue: A switch taking no argument. Equivalent spelling: --discard.\nIf omitted: Retain matching reads subject to the other filters.\nConditions: Conflicts with discarding or separately routing untrimmed reads and with demultiplexing.\nExample: Enable discard-trimmed on the single-read fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--discard-trimmed"
          }
        },
        {
          "id": "discard_unmatched",
          "label": "Keep adapter-matching reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 102,
            "prefix": "--discard-untrimmed"
          },
          "doc": "Purpose: Filter reads without an adapter match.\nValue: A switch taking no argument. Equivalent spelling: --trimmed-only.\nIf omitted: Keep untrimmed reads in the ordinary output unless separately routed.\nConditions: Conflicts with discard-trimmed and untrimmed-output. In paired data, see the matching rule for the selected mates.\nExample: Enable discard-untrimmed to retain the three matching reads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--discard-untrimmed"
          }
        },
        {
          "id": "discard_casava",
          "label": "Drop failed CASAVA reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 105,
            "prefix": "--discard-casava"
          },
          "doc": "Purpose: Filter records carrying the failed-filter marker in the Illumina read comment.\nValue: A switch taking no argument.\nIf omitted: Ignore the CASAVA filter indicator.\nConditions: Use headers containing the CASAVA fields, for example 1:Y:0:1.\nExample: Enable discard-casava on casava.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--discard-casava"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress the text report",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress progress and the ordinary report while retaining errors, selected sequence outputs and named JSON.\nValue: A switch taking no argument.\nIf omitted: Print the usual status and report.\nConditions: Cannot be combined with an explicit --report selection.\nExample: Enable quiet with --json report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "report",
          "label": "Text report style",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "full",
                "minimal"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 111,
            "prefix": "--report"
          },
          "doc": "Purpose: Choose the detailed text report or a compact tab-separated summary.\nValue: full gives detailed statistics. minimal gives a header and data row with input and output metrics.\nIf omitted: Print the full report unless quiet is enabled.\nConditions: The report uses stderr when sequence output occupies stdout and usually stdout for named output.\nExample: minimal",
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          }
        },
        {
          "id": "json_report",
          "label": "Structured run report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 114,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write metrics, adapter details and the effective command arguments to JSON.\nValue: New output path, conventionally ending in .cutadapt.json.\nIf omitted: Do not create a JSON report.\nConditions: In paired input read_counts uses pairs and basepair_counts separates the mates. Select a unique writable filename.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "output",
          "label": "Main sequence output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 117,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write processed sequences to the named output, or to sample files selected by the adapter name placeholders.\nValue: Relative output name, - for stdout, or a template with {name} or the paired {name1} and {name2}. Recognized compressed suffixes select compression. Equivalent spelling: --output.\nIf omitted: Single-end sequences go to stdout and text reporting goes to stderr.\nConditions: Supply a distinct writable path. For separate mate outputs provide -p. Use matching templates for both mates when demultiplexing.\nExample: trimmed.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "fasta",
          "label": "Write single-end FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--fasta"
          },
          "doc": "Purpose: Choose FASTA for single-end output, including sequence records arriving as FASTQ.\nValue: A switch taking no argument.\nIf omitted: Use the native format detection from input and output names.\nConditions: The paired sink in 5.2 does not pass this switch through as force_fasta. File suffixes can still affect writer format.\nExample: Enable fasta to write the single-input records without quality lines.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta"
          }
        },
        {
          "id": "compression",
          "label": "Output compression level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 123,
            "prefix": "--compression-level"
          },
          "doc": "Purpose: Set the compressor setting for named compressed outputs.\nValue: Integer level supported by the selected compression format and backend.\nIf omitted: Use the release default of 1.\nConditions: Applies to compressed output. The suite uses different compressors for gz, bz2, xz and zst.\nExample: 3 for out.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compression-level"
          }
        },
        {
          "id": "info",
          "label": "Per-read adapter information",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 126,
            "prefix": "--info-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write tab-separated read and adapter match information. A nonmatch has -1 in the second column.\nValue: Writable TSV output path.\nIf omitted: Do not write this match table.\nConditions: In paired data this describes R1. Supply --info-file-paired as well to obtain the R2 table.\nExample: adapters.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--info-file"
          }
        },
        {
          "id": "rest",
          "label": "Sequence flanking an internal adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 129,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the stretch before a 5-prime match or after a 3-prime match, followed by the read name.\nValue: Writable text output path. Equivalent spelling: --rest-file.\nIf omitted: Do not create this auxiliary file.\nConditions: An empty outside stretch produces no rest record. The writer uses the last recorded match. Paired processing uses R1 for this file.\nExample: rest.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--rest-file"
          }
        },
        {
          "id": "wildcard",
          "label": "Bases at adapter wildcard positions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 132,
            "prefix": "--wildcard-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Report observed read bases matching N positions in the adapter and the read identifiers.\nValue: Writable text output path.\nIf omitted: Do not write wildcard records.\nConditions: Accuracy is limited with indels. In paired data this auxiliary file refers to R1.\nExample: wild.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--wildcard-file"
          }
        },
        {
          "id": "short_out",
          "label": "Reads below the minimum",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 135,
            "prefix": "--too-short-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the records filtered by the minimum length to a side file.\nValue: Writable sequence output path.\nIf omitted: Discard over-filtered short reads when -m is active.\nConditions: Requires -m. Provide the R2 side file for ordinary separate paired output.\nExample: short.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--too-short-output"
          }
        },
        {
          "id": "long_out",
          "label": "Reads above the maximum",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 138,
            "prefix": "--too-long-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write records filtered by the maximum length to this side file.\nValue: Writable sequence output path.\nIf omitted: Discard overlong reads when -M is active.\nConditions: Requires -M. Provide the R2 side file for ordinary separate paired output.\nExample: long.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--too-long-output"
          }
        },
        {
          "id": "unmatched_out",
          "label": "Unmatched reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 141,
            "prefix": "--untrimmed-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reads assigned to the untrimmed category to a named output.\nValue: Writable sequence output path, or the explicit unknown bin for simple demultiplexing.\nIf omitted: Normally keep untrimmed and trimmed reads together. Demultiplexing normally uses an unknown bin.\nConditions: Conflicts with discard switches. Separate ordinary paired output requires its R2 counterpart. Combinatorial demultiplexing manages its own unknown bins.\nExample: unmatched.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--untrimmed-output"
          }
        },
        {
          "id": "back2",
          "label": "R2 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 144,
            "prefix": "-A",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Search for this adapter in R2 and process the match and downstream bases.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order.\nIf omitted: Skip this R2 3-prime specification.\nConditions: Requires paired input with an appropriate output layout.\nExample: CCTTCC",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "front2",
          "label": "R2 5-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 147,
            "prefix": "-G",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Search at the 5-prime end of R2 and process the match and upstream sequence.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order.\nIf omitted: Skip this R2 5-prime specification.\nConditions: Requires paired input. Prefix ^ anchors the match.\nExample: C=^TTT",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "anywhere2",
          "label": "R2 adapter at either end",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Find an R2 adapter with the start/end behavior of the single-read anywhere search.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order.\nIf omitted: Skip this R2 either-end specification.\nConditions: Requires paired input.\nExample: CCTTCC",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "cut2",
          "label": "R2 unconditional cut",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 153,
            "prefix": "-U"
          },
          "doc": "Purpose: Clip a fixed number of bases from R2 before quality and adapter operations.\nValue: Signed base count. Positive removes leading bases, negative removes trailing bases, zero has no effect.\nIf omitted: No fixed cut on R2. The R1 -u cut does not carry over.\nConditions: Up to two occurrences can remove different ends. Requires paired reads.\nExample: -1",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "cut2_again",
          "label": "Second R2 cut",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 154,
            "prefix": "-U"
          },
          "doc": "Purpose: Clip the other end with another occurrence of the same native switch.\nValue: Signed length in bases. Positive clips the beginning, negative clips the end.\nIf omitted: Only the other supplied cuts run.\nConditions: Two nonzero cuts on the same mate must have different signs. Each switch operates before adapter trimming.\nExample: -2 removes two bases at the end.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "quality2",
          "label": "R2 quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 156,
            "prefix": "-Q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the inherited R1 trimming cutoffs specifically for R2.\nValue: One 3-prime cutoff or one 5-prime,3-prime pair, in Phred units.\nIf omitted: Inherit the R1 cutoffs.\nConditions: Use 0 to disable inherited trimming on R2. Requires paired input.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "length2",
          "label": "Final R2 length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 159,
            "prefix": "-L"
          },
          "doc": "Purpose: Shorten R2 after earlier processing to the indicated signed target length.\nValue: Signed base count. Positive keeps the prefix and negative keeps the suffix.\nIf omitted: Use the -l value on R2 if one was set.\nConditions: Requires paired data for this R2 setting.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "paired_output",
          "label": "Main R2 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 162,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write R2 in step with the records written for R1.\nValue: Distinct writable output name or matching demultiplexing template. Equivalent spelling: --paired-output.\nIf omitted: Single-end data use no R2 path. Interleaved output combines the two mates in one stream or file.\nConditions: Without interleaving, paired processing needs both -o and -p and two input files.\nExample: out.2.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--paired-output"
          }
        },
        {
          "id": "info2",
          "label": "R2 per-read adapter information",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 165,
            "prefix": "--info-file-paired",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the R2 match table alongside the R1 match table.\nValue: Writable TSV output path.\nIf omitted: Write no R2 information table.\nConditions: Supply --info-file too. In 5.2 the R2 option alone can succeed without creating this file.\nExample: r2.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--info-file-paired"
          }
        },
        {
          "id": "pair_adapters",
          "label": "Require a match on both members of an adapter pair",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 168,
            "prefix": "--pair-adapters"
          },
          "doc": "Purpose: Compare R1 and R2 adapters in corresponding list order and apply the action when both match.\nValue: A switch taking no argument.\nIf omitted: Select the best adapter for each mate independently.\nConditions: Requires equal nonempty adapter lists, paired data and one round. Incompatible with revcomp and combinatorial demultiplexing.\nExample: Enable pair-adapters for matched A/C and B/D adapter pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pair-adapters"
          }
        },
        {
          "id": "pair_filter",
          "label": "Mate criterion for filtering",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "any",
                "both",
                "first"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 171,
            "prefix": "--pair-filter"
          },
          "doc": "Purpose: Choose how the two mate decisions remove or redirect the entire pair.\nValue: any filters if either mate meets the criterion, both requires both, first uses R1.\nIf omitted: Use any. For untrimmed filtering with adapters provided on only one side, the release uses both.\nConditions: Read counts in the paired report count pairs. The override for one-sided adapter searches also applies to ordinary untrimmed diversion.\nExample: both",
          "taffish:cli": {
            "origin": "local",
            "long": "--pair-filter"
          }
        },
        {
          "id": "interleaved",
          "label": "Read or write alternating mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 174,
            "prefix": "--interleaved"
          },
          "doc": "Purpose: Treat one input as interleaved, or combine paired output records in R1,R2 order when there is no separate R2 output.\nValue: A switch taking no argument.\nIf omitted: Use separate files for paired data.\nConditions: One interleaved input can produce two named files. Two input files can produce one interleaved output. Mate names and order must agree.\nExample: Enable interleaved for interleaved.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interleaved"
          }
        },
        {
          "id": "unmatched_out2",
          "label": "R2 unmatched reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 177,
            "prefix": "--untrimmed-paired-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the second member of pairs diverted to the unmatched stream.\nValue: Writable mate-2 sequence filename.\nIf omitted: Use the corresponding ordinary output policy.\nConditions: Use alongside --untrimmed-output in separate paired mode.\nExample: miss.2.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--untrimmed-paired-output"
          }
        },
        {
          "id": "short_out2",
          "label": "R2 for short pairs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 180,
            "prefix": "--too-short-paired-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the second mate for pairs diverted by the minimum length filter.\nValue: Writable mate-2 sequence filename.\nIf omitted: Discard short pairs when a minimum is active and no side files are requested.\nConditions: Requires -m. Use the matching R1 side file in separate paired mode.\nExample: short.2.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--too-short-paired-output"
          }
        },
        {
          "id": "long_out2",
          "label": "R2 for long pairs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 183,
            "prefix": "--too-long-paired-output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the second mate for pairs diverted by the maximum length filter.\nValue: Writable mate-2 sequence filename.\nIf omitted: Discard long pairs when a maximum is active and no side files are requested.\nConditions: Requires -M. Use the matching R1 side file in separate paired mode.\nExample: long.2.fq",
          "taffish:cli": {
            "origin": "local",
            "long": "--too-long-paired-output"
          }
        },
        {
          "id": "ordered_adapters",
          "label": "Ordered additional adapter options",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Pass a sequence of adapter specifications in the original order, including repeats of the same option.\nValue: One attached native option per item, for example -gA=^AAA, -gB=^CCC or --front=B=^CCC. The letter and specification travel together as one argument.\nIf omitted: Use only the individual adapter fields, if supplied.\nConditions: Use the list alone to control cross-type order. It follows the separate adapter fields. Preserve the order of both native lists with pair-adapters. An arbitrary per-adapter parameter string containing a semicolon is outside the wrapper encoding.\nExample: [\"-gA=^AAA\", \"-gB=^CCC\"] creates two named front adapters."
        },
        {
          "id": "more_suffixes",
          "label": "Additional name suffixes",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 202,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Pass further occurrences of the native name suffix removal option in order.\nValue: One complete --strip-suffix=TEXT argument per item.\nIf omitted: Use the single suffix field if set.\nConditions: The entries follow the initial --strip-suffix. They affect record names, including names without a matching adapter.\nExample: [\"--strip-suffix=.old\"]"
        },
        {
          "id": "adapter_file",
          "label": "FASTA of 3-prime adapters",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 199,
            "prefix": "--adapter=file:",
            "separate": false
          },
          "doc": "Purpose: Read adapter specifications and names from this staged FASTA resource.\nValue: A readable FASTA with one named adapter per record.\nIf omitted: Use other supplied adapter specifications, or omit adapter searching.\nConditions: The native long option joins file: and the staged pathname in one argument. For this joined binding choose a path whose components are plain shell words without spaces or metacharacters. For other adapter positions see the corresponding native file: form.\nExample: adapters.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--adapter",
            "short": "-a"
          }
        },
        {
          "id": "reads",
          "label": "Input reads or first mate",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 400,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a readable FASTQ or FASTA. In separate paired data this is R1. In interleaved mode it can hold alternating mates.\nValue: One File. A filename suffix selects input decompression for supported compression formats.\nIf omitted: A data run needs read input. Native help and version do not need sequence data.\nConditions: For pairs, provide concordant identifiers in the same order. Use a stream form when the native operand is a dash.\nExample: single.fq for single-end data or left.fq for R1."
        },
        {
          "id": "mate",
          "label": "Second mate file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 401,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide R2 for paired input split across two resources.\nValue: One readable FASTQ or FASTA in the same read-pair order as R1.\nIf omitted: Use single-end input, or an interleaved file when interleaved mode is selected.\nConditions: Supply two separate primary outputs or select interleaved output. Only one native operand can consume the finite stdin stream.\nExample: right.fq"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics or report",
          "doc": "Native standard error, including the text report when data use stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequence_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named primary, diverted and demultiplexed sequences",
          "doc": "Inspect primary outputs, diverted reads and sample bins by the filenames selected in the job. Files with standard sequence and compression extensions are collected, even when empty.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fna",
              "*/*.fna",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fq.bz2",
              "*/*.fq.bz2",
              "*.fq.xz",
              "*/*.fq.xz",
              "*.fq.zst",
              "*/*.fq.zst",
              "*.fastq.gz",
              "*/*.fastq.gz",
              "*.fastq.bz2",
              "*/*.fastq.bz2",
              "*.fastq.xz",
              "*/*.fastq.xz",
              "*.fastq.zst",
              "*/*.fastq.zst",
              "*.fa.gz",
              "*/*.fa.gz",
              "*.fa.bz2",
              "*/*.fa.bz2",
              "*.fa.xz",
              "*/*.fa.xz",
              "*.fa.zst",
              "*/*.fa.zst",
              "*.fasta.gz",
              "*/*.fasta.gz",
              "*.fasta.bz2",
              "*/*.fasta.bz2",
              "*.fasta.xz",
              "*/*.fasta.xz",
              "*.fasta.zst",
              "*/*.fasta.zst",
              "*.fna.gz",
              "*/*.fna.gz",
              "*.fna.bz2",
              "*/*.fna.bz2",
              "*.fna.xz",
              "*/*.fna.xz",
              "*.fna.zst",
              "*/*.fna.zst"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named JSON reports",
          "doc": "Named machine-readable reports in the working directory or an immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "table_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Match information and other text files",
          "doc": "Match information tables, remaining sequence and observed wildcard bases in files with these extensions.",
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
          "role": "unknown",
          "doc": "Use named files in this form. The dedicated stdin forms connect a finite source to the native dash for the first or second operand."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text."
        },
        "stderr": {
          "role": "mixed",
          "doc": "When reads go to stdout, read the human report here. Errors and warnings can appear here. The no-arguments native usage exits 2 and prints to stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Seven unadvertised maintainer or compatibility options are outside the public help. The native per-adapter semicolon grammar cannot pass through this profile's quoted-word encoding. A file: resource in free text must already be visible. The typed staged 3-prime adapter File uses a transport-safe path."
        ],
        "missingOutputs": [
          "Standard output and error are captured separately. Named files with the documented suffixes in the output directory or one immediate subdirectory are collected. Other suffixes, deeper, hidden or external paths require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "debug"
              },
              {
                "input": "debug_again"
              },
              {
                "input": "cores"
              },
              {
                "input": "back"
              },
              {
                "input": "front"
              },
              {
                "input": "anywhere"
              },
              {
                "input": "error_rate"
              },
              {
                "input": "no_indels"
              },
              {
                "input": "times"
              },
              {
                "input": "overlap"
              },
              {
                "input": "read_wildcards"
              },
              {
                "input": "literal_adapters"
              },
              {
                "input": "action"
              },
              {
                "input": "revcomp"
              },
              {
                "input": "cut"
              },
              {
                "input": "cut_again"
              },
              {
                "input": "nextseq"
              },
              {
                "input": "quality"
              },
              {
                "input": "quality_base"
              },
              {
                "input": "poly_a"
              },
              {
                "input": "length"
              },
              {
                "input": "trim_n"
              },
              {
                "input": "length_tag"
              },
              {
                "input": "strip_suffix"
              },
              {
                "input": "prefix"
              },
              {
                "input": "suffix"
              },
              {
                "input": "rename"
              },
              {
                "input": "zero_cap"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "max_n"
              },
              {
                "input": "max_ee"
              },
              {
                "input": "max_aer"
              },
              {
                "input": "discard_matched"
              },
              {
                "input": "discard_unmatched"
              },
              {
                "input": "discard_casava"
              },
              {
                "input": "quiet"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "fasta"
              },
              {
                "input": "compression"
              },
              {
                "input": "info"
              },
              {
                "input": "rest"
              },
              {
                "input": "wildcard"
              },
              {
                "input": "short_out"
              },
              {
                "input": "long_out"
              },
              {
                "input": "unmatched_out"
              },
              {
                "input": "back2"
              },
              {
                "input": "front2"
              },
              {
                "input": "anywhere2"
              },
              {
                "input": "cut2"
              },
              {
                "input": "cut2_again"
              },
              {
                "input": "quality2"
              },
              {
                "input": "length2"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "info2"
              },
              {
                "input": "pair_adapters"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "interleaved"
              },
              {
                "input": "unmatched_out2"
              },
              {
                "input": "short_out2"
              },
              {
                "input": "long_out2"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "more_suffixes"
              },
              {
                "input": "adapter_file"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "read-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reads"
              }
            },
            "doc": "A processing run needs at least one sequence input.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "native_help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_help"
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
                          "input": "native_version"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_version"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            }
          },
          {
            "key": "cores-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cores"
              },
              "value": 0
            },
            "doc": "The native lower bound for cores is 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cores"
                  }
                }
              ]
            }
          },
          {
            "key": "overlap-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "overlap"
              },
              "value": 1
            },
            "doc": "The native lower bound for overlap is 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "overlap"
                  }
                }
              ]
            }
          },
          {
            "key": "quiet-report",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "quiet"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit report style conflicts with quiet mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "report"
                  }
                }
              ]
            }
          },
          {
            "key": "discard_matched-discard_unmatched",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "discard_unmatched"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "discard_unmatched"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose one policy for unmatched or matched reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "discard_matched"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discard_matched"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "discard_matched-unmatched_out",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "unmatched_out"
                }
              }
            },
            "doc": "Choose one policy for unmatched or matched reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "discard_matched"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discard_matched"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "discard_unmatched-unmatched_out",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "unmatched_out"
                }
              }
            },
            "doc": "Choose one policy for unmatched or matched reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "discard_unmatched"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discard_unmatched"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "discard_matched-unmatched_out2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "unmatched_out2"
                }
              }
            },
            "doc": "Choose one policy for unmatched or matched reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "discard_matched"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discard_matched"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "discard_unmatched-unmatched_out2",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "unmatched_out2"
                }
              }
            },
            "doc": "Choose one policy for unmatched or matched reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "discard_unmatched"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "discard_unmatched"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "rename-prefix",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "prefix"
                    }
                  },
                  {
                    "op": "not",
                    "arg": {
                      "op": "eq",
                      "ref": {
                        "input": "prefix"
                      },
                      "value": ""
                    }
                  }
                ]
              }
            },
            "doc": "A rename template conflicts with a nonempty name prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "rename"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "rename"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "rename-suffix",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "suffix"
                    }
                  },
                  {
                    "op": "not",
                    "arg": {
                      "op": "eq",
                      "ref": {
                        "input": "suffix"
                      },
                      "value": ""
                    }
                  }
                ]
              }
            },
            "doc": "A rename template conflicts with a nonempty name suffix.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "rename"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "rename"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "short_out-limit",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "minimum"
              }
            },
            "doc": "Provide the matching length cutoff when collecting this diversion.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "short_out"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "short_out"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "short_out2-limit",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "minimum"
              }
            },
            "doc": "Provide the matching length cutoff when collecting this diversion.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "short_out2"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "short_out2"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "long_out-limit",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "maximum"
              }
            },
            "doc": "Provide the matching length cutoff when collecting this diversion.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "long_out"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "long_out"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "long_out2-limit",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "maximum"
              }
            },
            "doc": "Provide the matching length cutoff when collecting this diversion.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "long_out2"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "long_out2"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "paired-no-rc",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "revcomp"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "revcomp"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Paired-adapter matching cannot compare reverse orientations.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "pair_adapters"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pair_adapters"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "paired-one-round",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "times"
              },
              "value": 1
            },
            "doc": "Paired-adapter matching uses one adapter-search round.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pair_adapters"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pair_adapters"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "times"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "retained-one-round",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "times"
              },
              "value": 1
            },
            "doc": "The native retain and crop actions cannot use multiple adapter rounds.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "times"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "action"
                          },
                          "value": "retain"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "action"
                          },
                          "value": "crop"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "two-mate-outputs",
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
                        "input": "output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "output"
                        },
                        "value": ""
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
                        "input": "paired_output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "paired_output"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Separate non-interleaved mates require both -o and -p with distinct destinations.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "second-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "mate"
              }
            },
            "doc": "Separate mate-specific processing requires a second input file when interleaving is off.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "anywhere2"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "back2"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cut2"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cut2_again"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "front2"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "info2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "info2"
                                },
                                "value": ""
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
                                "input": "long_out2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "long_out2"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pair_filter"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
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
                                "input": "quality2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "quality2"
                                },
                                "value": ""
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
                                "input": "short_out2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "short_out2"
                                },
                                "value": ""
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
                                "input": "unmatched_out2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "unmatched_out2"
                                },
                                "value": ""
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
                                "input": "length2"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "length2"
                                },
                                "value": 0
                              }
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "pair-adapters-input",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mate"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "interleaved"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "interleaved"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Pair-adapters requires two mate inputs or a single interleaved input.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "pair_adapters"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pair_adapters"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "short_out-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "short_out2"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "short_out"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "short_out"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "short_out2-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "short_out"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "short_out2"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "short_out2"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "long_out-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "long_out2"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "long_out"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "long_out"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "long_out2-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "long_out"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "long_out2"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "long_out2"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "unmatched_out-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "unmatched_out2"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "unmatched_out2"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "unmatched_out"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "unmatched_out"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "unmatched_out2-partner",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "unmatched_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "unmatched_out"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Provide both side files for ordinary, separate paired output.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "mate"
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
                              "input": "interleaved"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "interleaved"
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
                            "input": "unmatched_out2"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "unmatched_out2"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read Cutadapt help",
            "doc": "Show the 5.2 command-line help, including the short and long spellings. No reads are needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_help"
              }
            ],
            "common": [
              {
                "input": "native_help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Show the 5.2 command-line help, including the short and long spellings. No reads are needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_help"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_version"
                    }
                  }
                },
                "doc": "For this usage, select -h alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the native version",
            "doc": "Print 5.2. Use package-version for the complete TAFFISH identity.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "native_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print 5.2. Use package-version for the complete TAFFISH identity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_version"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit -h. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
            ]
          },
          {
            "key": "copy",
            "label": "Copy or convert sequence records",
            "doc": "Supply a single readable FASTQ or FASTA and a writable output name. With no selected modifiers, the records pass through.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a single readable FASTQ or FASTA and a writable output name. With no selected modifiers, the records pass through.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-copy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/copy/result.json"
            ]
          },
          {
            "key": "trim-file",
            "label": "Trim adapters to a named file",
            "doc": "Supply a single FASTQ and its expected adapter. The main FASTQ contains the processed reads. When requested, JSON gives the input, output and match counts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "fasta"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a single FASTQ and its expected adapter. The main FASTQ contains the processed reads. When requested, JSON gives the input, output and match counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "fasta",
                "doc": "Use the measured fasta example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fa"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  }
                ]
              },
              {
                "key": "force-fasta",
                "doc": "Use the measured force fasta example with these inputs and inspect the stated products.",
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
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fa"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trim-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/single-file/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/fasta/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/force-fasta/result.json"
            ]
          },
          {
            "key": "stdout",
            "label": "Send trimmed reads to stdout",
            "doc": "Omit the output filename. Read processed sequence data from capture.stdout and the text report from capture.stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "output"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Omit the output filename. Read processed sequence data from capture.stdout and the text report from capture.stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/single-stdout/result.json"
            ]
          },
          {
            "key": "adapter-file",
            "label": "Read adapter sequences from FASTA",
            "doc": "Choose a staged adapter FASTA and a reads file. Each adapter record supplies a name and sequence. The example gives the same reads as the inline 3-prime adapter.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "adapter_file"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "adapter_file"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a staged adapter FASTA and a reads file. Each adapter record supplies a name and sequence. The example gives the same reads as the inline 3-prime adapter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "adapter_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "adapters.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-adapter-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "adapter_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/adapter-file/result.json"
            ]
          },
          {
            "key": "named-front",
            "label": "Find an anchored 5-prime adapter",
            "doc": "Look for a named adapter anchored at the beginning of R1. The second example searches an independent named 5-prime adapter in R2 as well. Per-mate statistics are in JSON.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "front"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "front2"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "front"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Look for a named adapter anchored at the beginning of R1. The second example searches an independent named 5-prime adapter in R2 as well. Per-mate statistics are in JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "front"
                    },
                    "value": "A=^AAA"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.fq"
                    }
                  }
                ]
              },
              {
                "key": "paired-front",
                "doc": "Use the measured paired front example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "front"
                    },
                    "value": "A=^AAA"
                  },
                  {
                    "ref": {
                      "input": "front2"
                    },
                    "value": "C=^TTT"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-named-front",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "front"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/front-named/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/paired-front/result.json"
            ]
          },
          {
            "key": "quoted-filenames",
            "label": "Write separate outputs with descriptive filenames",
            "doc": "Give whole filenames as values. The main FASTQ contains a space and the JSON name includes an apostrophe. The wrapper preserves both names.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give whole filenames as values. The main FASTQ contains a space and the JSON name includes an apostrophe. The wrapper preserves both names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed reads.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "lane one's report.json"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quoted-filenames",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "json_report"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/quoted-output/result.json"
            ]
          },
          {
            "key": "search",
            "label": "Adjust matching criteria",
            "doc": "Set the search overlap and tolerated errors. The release applies wildcard and gap policies during matching. Read the resulting FASTQ alongside the report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "error_rate"
              },
              {
                "input": "no_indels"
              },
              {
                "input": "times"
              },
              {
                "input": "overlap"
              },
              {
                "input": "read_wildcards"
              },
              {
                "input": "literal_adapters"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "error_rate"
              },
              {
                "input": "no_indels"
              },
              {
                "input": "times"
              },
              {
                "input": "overlap"
              },
              {
                "input": "read_wildcards"
              },
              {
                "input": "literal_adapters"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the search overlap and tolerated errors. The release applies wildcard and gap policies during matching. Read the resulting FASTQ alongside the report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "error_rate"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "no_indels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "times"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "read_wildcards"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "literal_adapters"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-search",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "overlap"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "error_rate"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/search/result.json"
            ]
          },
          {
            "key": "either-end",
            "label": "Search either end of a read",
            "doc": "Use the anywhere search when an adapter can occur at either end. The paired example specifies an independent R2 adapter and writes two mate files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "anywhere"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "anywhere2"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "anywhere"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the anywhere search when an adapter can occur at either end. The paired example specifies an independent R2 adapter and writes two mate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "anywhere"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "paired-anywhere",
                "doc": "Use the measured paired anywhere example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "anywhere"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "anywhere2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-either-end",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "anywhere"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/anywhere/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/paired-anywhere/result.json"
            ]
          },
          {
            "key": "action",
            "label": "Choose what to do with an adapter match",
            "doc": "Select a native action explicitly. Compare the resulting sequence with the input. The none example preserves bases and still reports adapter matches.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "action"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "json_report"
              }
            ],
            "common": [
              {
                "input": "action"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a native action explicitly. Compare the resulting sequence with the input. The none example preserves bases and still reports adapter matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "action"
                    },
                    "value": "mask"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "lowercase",
                "doc": "Use the measured lowercase example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "action"
                    },
                    "value": "lowercase"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "retain",
                "doc": "Use the measured retain example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "action"
                    },
                    "value": "retain"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "crop",
                "doc": "Use the measured crop example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "action"
                    },
                    "value": "crop"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "action-none",
                "doc": "Use the measured action none example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "action"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-action",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "action"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/mask/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/lowercase/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/retain/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/crop/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/action-none/result.json"
            ]
          },
          {
            "key": "reverse",
            "label": "Compare adapter orientations",
            "doc": "Search both orientations and examine the header and the JSON count for changed orientation. The fixture contains one reverse-complemented output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "revcomp"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "revcomp"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Search both orientations and examine the header and the JSON count for changed orientation. The fixture contains one reverse-complemented output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "revcomp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "mixed.fq"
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
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "revcomp"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "revcomp"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/revcomp/result.json"
            ]
          },
          {
            "key": "fixed-cut",
            "label": "Clip bases from both ends",
            "doc": "Give the native cut twice with opposite signs to clip both ends before adapter matching. The paired example changes R2 only.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cut"
              },
              {
                "input": "cut_again"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "cut2"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "cut2_again"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "cut"
              },
              {
                "input": "cut_again"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the native cut twice with opposite signs to clip both ends before adapter matching. The paired example changes R2 only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cut"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "cut_again"
                    },
                    "value": -2
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "fixed-cut-r2",
                "doc": "Use the measured fixed cut r2 example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cut2"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "cut2_again"
                    },
                    "value": -1
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fixed-cut",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cut"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "cut2"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/fixed-cut/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/fixed-cut-r2/result.json"
            ]
          },
          {
            "key": "quality",
            "label": "Trim low-quality ends and filter short reads",
            "doc": "Use the quality-bearing fixture, a 3-prime cutoff, and a minimum retained length. Inspect the output reads, the short diversion and JSON quality-trimmed bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "short_out"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "short_out"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the quality-bearing fixture, a 3-prime cutoff, and a minimum retained length. Inspect the output reads, the short diversion and JSON quality-trimmed bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "quality"
                    },
                    "value": "20"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "short_out"
                    },
                    "value": "short.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "quality.fq.out.fastq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "quality"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "minimum"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "diversions",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/quality/result.json"
            ]
          },
          {
            "key": "nextseq",
            "label": "Trim NextSeq dark-cycle tails",
            "doc": "Set the 3-prime cutoff and use the quality-bearing fixture with a high-quality G tail. Compare to the other input read.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "nextseq"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "nextseq"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the 3-prime cutoff and use the quality-bearing fixture with a high-quality G tail. Compare to the other input read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nextseq"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "dark.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nextseq",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "nextseq"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/nextseq/result.json"
            ]
          },
          {
            "key": "poly-a",
            "label": "Trim terminal poly-A",
            "doc": "Select poly-A trimming. The fixture loses twelve terminal bases from one read while an internal stretch remains.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "poly_a"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "poly_a"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select poly-A trimming. The fixture loses twelve terminal bases from one read while an internal stretch remains.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "poly_a"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "polya.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-poly-a",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "poly_a"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "poly_a"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/polya/result.json"
            ]
          },
          {
            "key": "trim-ambiguous",
            "label": "Handle ambiguous bases",
            "doc": "Choose either terminal N trimming or a cutoff on N content. Terminal trimming changes the sequence. The count filter changes which records are retained.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "trim_n"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "max_n"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "json_report"
              }
            ],
            "common": [
              {
                "input": "trim_n"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose either terminal N trimming or a cutoff on N content. Terminal trimming changes the sequence. The count filter changes which records are retained.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trim_n"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "ambiguous.fq"
                    }
                  }
                ]
              },
              {
                "key": "max-n",
                "doc": "Use the measured max n example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "max_n"
                    },
                    "value": 0.4
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "ambiguous.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trim-ambiguous",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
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
                                "input": "trim_n"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "trim_n"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "max_n"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/trim-n/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/max-n/result.json"
            ]
          },
          {
            "key": "phred",
            "label": "Correct negative Phred values",
            "doc": "Use the Phred+64 fixture with zero-capping. A quality character below the specified offset becomes the character for zero.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "quality_base"
              },
              {
                "input": "zero_cap"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "quality_base"
              },
              {
                "input": "zero_cap"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the Phred+64 fixture with zero-capping. A quality character below the specified offset becomes the character for zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "quality_base"
                    },
                    "value": 64
                  },
                  {
                    "ref": {
                      "input": "zero_cap"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "offset.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-phred",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "quality_base"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "zero_cap"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "zero_cap"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/zero-cap/result.json"
            ]
          },
          {
            "key": "expected-errors",
            "label": "Filter by expected error counts and rates",
            "doc": "Use FASTQ qualities with both error filters. Compare retained reads and their filtering categories in the JSON.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "max_ee"
              },
              {
                "input": "max_aer"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "max_ee"
              },
              {
                "input": "max_aer"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use FASTQ qualities with both error filters. Compare retained reads and their filtering categories in the JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "max_ee"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "max_aer"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expected-errors",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_ee"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_aer"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/expected-errors/result.json"
            ]
          },
          {
            "key": "average-error",
            "label": "Filter by average error rate alone",
            "doc": "Use the FASTQ file with three records and a 0.05 rate threshold. Only strong remains. All seven counters in read_counts.filtered are null because 5.2 omits this filter category from the report. Read the input and output counts and verify record IDs in FASTQ.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "max_aer"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "max_aer"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the FASTQ file with three records and a 0.05 rate threshold. Only strong remains. All seven counters in read_counts.filtered are null because 5.2 omits this filter category from the report. Read the input and output counts and verify record IDs in FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "max_aer"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-average-error",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_aer"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "json_report"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-04/runs/average-only/result.json"
            ]
          },
          {
            "key": "quality-baseline",
            "label": "Count the same FASTQ before filtering",
            "doc": "Run the quality fixture without trimming or filtering and request JSON. It keeps all three records and 24 bases, providing the reference counts for the average-error example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "max_aer"
              },
              {
                "input": "max_ee"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the quality fixture without trimming or filtering and request JSON. It keeps all three records and 24 bases, providing the reference counts for the average-error example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality-baseline",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "json_report"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "max_aer"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "max_ee"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-04/runs/quality-baseline/result.json"
            ]
          },
          {
            "key": "rename",
            "label": "Rename reads after processing",
            "doc": "Use the native template to write the input identifier and matching adapter name into each output header.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "rename"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "rename"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the native template to write the input identifier and matching adapter name into each output header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rename"
                    },
                    "value": "{id}_{adapter_name}"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rename",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rename"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/rename/result.json"
            ]
          },
          {
            "key": "header-edits",
            "label": "Edit parts of the read header",
            "doc": "Change a length tag to reflect the processed length, or strip a name suffix before adding prefix and suffix text. Check actual output headers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "length_tag"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "strip_suffix"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "more_suffixes"
              },
              {
                "input": "prefix"
              },
              {
                "input": "suffix"
              }
            ],
            "common": [
              {
                "input": "length_tag"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Change a length tag to reflect the processed length, or strip a name suffix before adding prefix and suffix text. Check actual output headers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "length_tag"
                    },
                    "value": "length="
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "length-tag.fq"
                    }
                  }
                ]
              },
              {
                "key": "name-pieces",
                "doc": "Use the measured name pieces example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "strip_suffix"
                    },
                    "value": ".unused"
                  },
                  {
                    "ref": {
                      "input": "more_suffixes"
                    },
                    "value": [
                      "--strip-suffix=.old"
                    ]
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "lane_"
                  },
                  {
                    "ref": {
                      "input": "suffix"
                    },
                    "value": "_done"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "marked.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-edits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "strip_suffix"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "length_tag"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/length-tag/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/name-pieces/result.json"
            ]
          },
          {
            "key": "filter-output",
            "label": "Route short and unmatched reads",
            "doc": "Give a minimum length and distinct destinations. Four input reads become two primary records, one short record and one unmatched record. The JSON output count covers the primary stream.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "minimum"
              },
              {
                "input": "short_out"
              },
              {
                "input": "unmatched_out"
              },
              {
                "input": "info"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "minimum"
              },
              {
                "input": "short_out"
              },
              {
                "input": "unmatched_out"
              },
              {
                "input": "info"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a minimum length and distinct destinations. Four input reads become two primary records, one short record and one unmatched record. The JSON output count covers the primary stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "3"
                  },
                  {
                    "ref": {
                      "input": "short_out"
                    },
                    "value": "short.fq"
                  },
                  {
                    "ref": {
                      "input": "unmatched_out"
                    },
                    "value": "unmatched.fq"
                  },
                  {
                    "ref": {
                      "input": "info"
                    },
                    "value": "adapters.tsv"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "main.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-filter-output",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "minimum"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "short_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "unmatched_out"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "diversions",
              "info",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/single-filter/result.json"
            ]
          },
          {
            "key": "long-output",
            "label": "Separate reads above a maximum length",
            "doc": "Route overlong records to a side file and retain the rest in the primary stream. Paired mode permits different cutoffs on R1 and R2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "maximum"
              },
              {
                "input": "long_out"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "long_out2"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "maximum"
              },
              {
                "input": "long_out"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Route overlong records to a side file and retain the rest in the primary stream. Paired mode permits different cutoffs on R1 and R2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "maximum"
                    },
                    "value": "8"
                  },
                  {
                    "ref": {
                      "input": "long_out"
                    },
                    "value": "long.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "paired-too-long",
                "doc": "Use the measured paired too long example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "maximum"
                    },
                    "value": "7:6"
                  },
                  {
                    "ref": {
                      "input": "long_out"
                    },
                    "value": "long.1.fq"
                  },
                  {
                    "ref": {
                      "input": "long_out2"
                    },
                    "value": "long.2.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-long-output",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "maximum"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "long_out"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "diversions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/too-long/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/paired-too-long/result.json"
            ]
          },
          {
            "key": "matched-filter",
            "label": "Keep reads by adapter detection",
            "doc": "Discard matching or nonmatching records using one selection. Compare the filtered and output counts to the original four reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "discard_matched"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "discard_unmatched"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "discard_matched"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Discard matching or nonmatching records using one selection. Compare the filtered and output counts to the original four reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "discard_matched"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "discard-untrimmed",
                "doc": "Use the measured discard untrimmed example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "discard_unmatched"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matched-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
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
                                "input": "discard_matched"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "discard_matched"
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
                                "input": "discard_unmatched"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "discard_unmatched"
                              },
                              "value": true
                            }
                          ]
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/discard-trimmed/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/discard-untrimmed/result.json"
            ]
          },
          {
            "key": "casava",
            "label": "Filter failed CASAVA records",
            "doc": "Use FASTQ headers carrying the CASAVA filter flag and read the dedicated JSON count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "discard_casava"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "discard_casava"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use FASTQ headers carrying the CASAVA filter flag and read the dedicated JSON count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "discard_casava"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "casava.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-casava",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "discard_casava"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "discard_casava"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/discard-casava/result.json"
            ]
          },
          {
            "key": "report",
            "label": "Choose a text report or suppress it",
            "doc": "Select a minimal TSV for compact per-run metrics or use quiet mode with a named JSON report. Sequence output remains available in both examples.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "json_report"
              }
            ],
            "common": [
              {
                "input": "report"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a minimal TSV for compact per-run metrics or use quiet mode with a named JSON report. Sequence output remains available in both examples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Use the measured quiet example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "report"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "quiet"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "quiet"
                              },
                              "value": true
                            }
                          ]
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/minimal-report/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/quiet/result.json"
            ]
          },
          {
            "key": "debug",
            "label": "Inspect matching diagnostics",
            "doc": "Enable one copy of debug for logging or two copies for alignment matrices. Use a small input and look alongside the named sequence product.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "debug"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "debug_again"
              }
            ],
            "common": [
              {
                "input": "debug"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable one copy of debug for logging or two copies for alignment matrices. Use a small input and look alongside the named sequence product.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "debug-matrices",
                "doc": "Use the measured debug matrices example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "debug_again"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-debug",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "debug"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "debug"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/debug/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/debug-matrices/result.json"
            ]
          },
          {
            "key": "compression",
            "label": "Write compressed sequence output",
            "doc": "Choose a compressed output suffix. The gzip, bzip2 and xz examples also read the corresponding compressed inputs. The zstd example writes zstd from uncompressed FASTQ. Compare records after decompression.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "compression"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a compressed output suffix. The gzip, bzip2 and xz examples also read the corresponding compressed inputs. The zstd example writes zstd from uncompressed FASTQ. Compare records after decompression.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq.gz"
                    }
                  }
                ]
              },
              {
                "key": "compress-bz2",
                "doc": "Use the measured compress bz2 example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq.bz2"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq.bz2"
                    }
                  }
                ]
              },
              {
                "key": "compress-xz",
                "doc": "Use the measured compress xz example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq.xz"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq.xz"
                    }
                  }
                ]
              },
              {
                "key": "compress-zst",
                "doc": "Use the measured compress zst example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq.zst"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              },
              {
                "key": "compression-level",
                "doc": "Use the measured compression level example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "compression"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq.gz"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compression",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/compress-gz/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/compress-bz2/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/compress-xz/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/compress-zst/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/compression-level/result.json"
            ]
          },
          {
            "key": "demultiplex",
            "label": "Split single-end reads by adapter name",
            "doc": "Give distinct names to anchored adapters and include {name} in the output template. Two barcode bins and one unknown bin receive one record each. JSON counts all three outputs in this mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "unmatched_out"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "unmatched_out"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give distinct names to anchored adapters and include {name} in the output template. Two barcode bins and one unknown bin receive one record each. JSON counts all three outputs in this mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "by-{name}.fq"
                  },
                  {
                    "ref": {
                      "input": "unmatched_out"
                    },
                    "value": "unknown.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "ordered_adapters"
                    },
                    "value": [
                      "-gA=^AAA",
                      "-gB=^CCC"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.fq"
                    }
                  }
                ]
              },
              {
                "key": "ordered-adapters",
                "doc": "Use the measured ordered adapters example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "by-{name}.fq"
                  },
                  {
                    "ref": {
                      "input": "unmatched_out"
                    },
                    "value": "unknown.fq"
                  },
                  {
                    "ref": {
                      "input": "ordered_adapters"
                    },
                    "value": [
                      "-gA=^AAA",
                      "-gB=^CCC"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-demultiplex",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ordered_adapters"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ordered_adapters"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bins",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/demultiplex/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/ordered-adapters/result.json"
            ]
          },
          {
            "key": "paired",
            "label": "Trim paired-end reads from separate files",
            "doc": "Supply R1 then R2 with their corresponding adapters and distinct primary outputs. The reference example has four pairs, matches on three R1s and two R2s, and 15 plus 13 output bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "cores"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "cores"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply R1 then R2 with their corresponding adapters and distinct primary outputs. The reference example has four pairs, matches on three R1s and two R2s, and 15 plus 13 output bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "cores"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/paired/result.json"
            ]
          },
          {
            "key": "paired-quality",
            "label": "Apply different settings to the mates",
            "doc": "Pass quality-bearing paired files in the same order. Specify independent quality and length settings. A zero R2 quality cutoff disables the inherited R1 setting.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "length2"
              },
              {
                "input": "length"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "length2"
              },
              {
                "input": "length"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass quality-bearing paired files in the same order. Specify independent quality and length settings. A zero R2 quality cutoff disables the inherited R1 setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "quality"
                    },
                    "value": "10,20"
                  },
                  {
                    "ref": {
                      "input": "quality2"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "length2"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "quality2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "length2"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/qualities-r2/result.json"
            ]
          },
          {
            "key": "paired-format",
            "label": "Check the format of paired sequence outputs",
            "doc": "5.2 reads --fasta in the parser but does not pass force_fasta to the paired writer. With FASTQ inputs and two .fq outputs both mate files still contain qualities. Inspect those files before assuming a format conversion.",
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
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "5.2 reads --fasta in the parser but does not pass force_fasta to the paired writer. With FASTQ inputs and two .fq outputs both mate files still contain qualities. Inspect those files before assuming a format conversion.",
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
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-format",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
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
                            "input": "fasta"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fasta"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/paired-force-fasta/result.json"
            ]
          },
          {
            "key": "interleaved-in",
            "label": "Read one alternating-mate file",
            "doc": "Use interleaved input, with adjacent R1 and R2 records and concordant identifiers. Write the pair to separate primary outputs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use interleaved input, with adjacent R1 and R2 records and concordant identifiers. Write the pair to separate primary outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interleaved-in",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "interleaved"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "interleaved"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "mate"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/interleaved-input/result.json"
            ]
          },
          {
            "key": "interleaved-out",
            "label": "Write mates interleaved",
            "doc": "Set interleaved and use one main output to write alternating R1 and R2 records. Input may be two ordinary mate files or one already interleaved file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set interleaved and use one main output to write alternating R1 and R2 records. Input may be two ordinary mate files or one already interleaved file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "pairs.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              },
              {
                "key": "interleaved-both",
                "doc": "Use the measured interleaved both example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "pairs.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interleaved-out",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "interleaved"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "interleaved"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "paired_output"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/interleaved-output/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/interleaved-both/result.json"
            ]
          },
          {
            "key": "pair-filter",
            "label": "Choose which mate triggers filtering",
            "doc": "Apply the same minimum length to all four pairs. any, both and first retain one, three and two pairs respectively. Each diverted pair appears in the two short files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "minimum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "short_out"
              },
              {
                "input": "short_out2"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "minimum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "short_out"
              },
              {
                "input": "short_out2"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Apply the same minimum length to all four pairs. any, both and first retain one, three and two pairs respectively. Each diverted pair appears in the two short files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "4"
                  },
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "any"
                  },
                  {
                    "ref": {
                      "input": "short_out"
                    },
                    "value": "short.1.fq"
                  },
                  {
                    "ref": {
                      "input": "short_out2"
                    },
                    "value": "short.2.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.2.fq"
                    }
                  }
                ]
              },
              {
                "key": "pair-filter-both",
                "doc": "Use the measured pair filter both example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "4"
                  },
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "both"
                  },
                  {
                    "ref": {
                      "input": "short_out"
                    },
                    "value": "short.1.fq"
                  },
                  {
                    "ref": {
                      "input": "short_out2"
                    },
                    "value": "short.2.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.2.fq"
                    }
                  }
                ]
              },
              {
                "key": "pair-filter-first",
                "doc": "Use the measured pair filter first example with these inputs and inspect the stated products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "4"
                  },
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "first"
                  },
                  {
                    "ref": {
                      "input": "short_out"
                    },
                    "value": "short.1.fq"
                  },
                  {
                    "ref": {
                      "input": "short_out2"
                    },
                    "value": "short.2.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pair-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pair_filter"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "minimum"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "diversions",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/pair-filter-any/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/pair-filter-both/result.json",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/pair-filter-first/result.json"
            ]
          },
          {
            "key": "paired-unmatched",
            "label": "Write unmatched pairs separately",
            "doc": "Give four distinct paths for the matched and unmatched mate outputs. Inspect both unmatched files alongside the corresponding R1 and R2 main files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "unmatched_out"
              },
              {
                "input": "unmatched_out2"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "unmatched_out"
              },
              {
                "input": "unmatched_out2"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give four distinct paths for the matched and unmatched mate outputs. Inspect both unmatched files alongside the corresponding R1 and R2 main files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "unmatched_out"
                    },
                    "value": "miss.1.fq"
                  },
                  {
                    "ref": {
                      "input": "unmatched_out2"
                    },
                    "value": "miss.2.fq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-unmatched",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "unmatched_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "unmatched_out2"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "diversions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/paired-unmatched/result.json"
            ]
          },
          {
            "key": "r2-only-filter",
            "label": "Filter on matches when only R2 has an adapter",
            "doc": "Select discard-untrimmed with an R2 adapter and request first as the general filter policy. In ordinary unmatched filtering Cutadapt overrides it to both when only one mate has adapters. This keeps the two pairs with a matching R2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pair_filter"
              },
              {
                "input": "discard_unmatched"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "pair_filter"
              },
              {
                "input": "discard_unmatched"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select discard-untrimmed with an R2 adapter and request first as the general filter policy. In ordinary unmatched filtering Cutadapt overrides it to both when only one mate has adapters. This keeps the two pairs with a matching R2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "first"
                  },
                  {
                    "ref": {
                      "input": "discard_unmatched"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-r2-only-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back2"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "discard_unmatched"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "discard_unmatched"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pair_filter"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-04/runs/r2-only-filter/result.json"
            ]
          },
          {
            "key": "pair-adapters",
            "label": "Use corresponding adapter pairs",
            "doc": "Pass equally long, nonempty R1 and R2 adapter lists in the intended order. Both members must match the same adapter pair. Read the per-mate counts from JSON.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pair_adapters"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "pair_adapters"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass equally long, nonempty R1 and R2 adapter lists in the intended order. Both members must match the same adapter pair. Read the per-mate counts from JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pair_adapters"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "ordered_adapters"
                    },
                    "value": [
                      "-gA=^AAA",
                      "-gB=^CCC",
                      "-GC=^TTT",
                      "-GD=^AAA"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pair-adapters",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pair_adapters"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pair_adapters"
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
                            "input": "ordered_adapters"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ordered_adapters"
                          },
                          "min": 1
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/paired-adapters/result.json"
            ]
          },
          {
            "key": "paired-demux",
            "label": "Split both mates by the R1 adapter name",
            "doc": "Include {name} in both output templates and supply named R1 adapters. The two mates from a record pair go to corresponding files in the same bin.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Include {name} in both output templates and supply named R1 adapters. The two mates from a record pair go to corresponding files in the same bin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "by-{name}.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "by-{name}.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "ordered_adapters"
                    },
                    "value": [
                      "-gA=^AAA",
                      "-gB=^CCC"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-demux",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ordered_adapters"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ordered_adapters"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bins",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/paired-demux/result.json"
            ]
          },
          {
            "key": "combinatorial",
            "label": "Split pairs by independent mate barcodes",
            "doc": "Put {name1} and {name2} in both templates. Count the records inside each bin. Three input pairs create six nonempty and twelve empty FASTQ files in the fixture.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "ordered_adapters"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Put {name1} and {name2} in both templates. Count the records inside each bin. Three input pairs create six nonempty and twelve empty FASTQ files in the fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "by-{name1}-{name2}.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "by-{name1}-{name2}.2.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "ordered_adapters"
                    },
                    "value": [
                      "-gA=^AAA",
                      "-gB=^CCC",
                      "-GC=^TTT",
                      "-GD=^AAA"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "indices.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-combinatorial",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ordered_adapters"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ordered_adapters"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bins",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/combinatorial/result.json"
            ]
          },
          {
            "key": "match-info",
            "label": "Record per-read match coordinates for both mates",
            "doc": "Give both info file paths to receive one table per mate. A nonmatch has -1 in column two. The paired-info option alone is ignored by the writer in this release.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "info"
              },
              {
                "input": "info2"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "info"
              },
              {
                "input": "info2"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give both info file paths to receive one table per mate. A nonmatch has -1 in column two. The paired-info option alone is ignored by the writer in this release.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "info"
                    },
                    "value": "r1.tsv"
                  },
                  {
                    "ref": {
                      "input": "info2"
                    },
                    "value": "r2.tsv"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-match-info",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "info"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "info2"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "info"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/paired-info/result.json"
            ]
          },
          {
            "key": "rest-wildcards",
            "label": "Inspect sequence beyond the adapter and wildcard calls",
            "doc": "Use an adapter containing an N, with an internal match followed by more bases. The example writes a remaining sequence and the observed wildcard base, each with its read name.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "rest"
              },
              {
                "input": "wildcard"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "rest"
              },
              {
                "input": "wildcard"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an adapter containing an N, with an internal match followed by more bases. The example writes a remaining sequence and the observed wildcard base, each with its read name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rest"
                    },
                    "value": "rest.txt"
                  },
                  {
                    "ref": {
                      "input": "wildcard"
                    },
                    "value": "wild.txt"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTNGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "wild.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rest-wildcards",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "wildcard"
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
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "info"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/wildcard-rest/result.json"
            ]
          },
          {
            "key": "front-rest",
            "label": "Inspect sequence before a 5-prime adapter",
            "doc": "Use an unanchored 5-prime adapter and a rest file. In the single-read fixture it records the three prefixes GCGC, CCCC and A. The corresponding primary FASTQ records are empty after trimming through this adapter at the read end.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "rest"
              },
              {
                "input": "output"
              },
              {
                "input": "front"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "rest"
              },
              {
                "input": "output"
              },
              {
                "input": "front"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an unanchored 5-prime adapter and a rest file. In the single-read fixture it records the three prefixes GCGC, CCCC and A. The corresponding primary FASTQ records are empty after trimming through this adapter at the read end.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rest"
                    },
                    "value": "front-rest.txt"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "front"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-front-rest",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "front"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "info"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-05/runs/front-rest/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr and the process exit status. A sequence stream on stdout redirects the text report to stderr. Native no-argument usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Processed reads",
            "doc": "The primary FASTA or FASTQ is at -o, with -p for a separate R2. In single-end mode it goes to stdout when -o is absent. Paired interleaved files contain successive R1/R2 records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diversions",
            "label": "Filtered reads",
            "doc": "Length and unmatched side outputs use the exact selected names. Paired non-interleaved diversion uses two files. Main output counts can exclude records saved in a side file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "json",
            "label": "Cutadapt JSON report",
            "doc": "Read the path given to --json. read_counts counts single reads or read pairs according to input.paired. basepair_counts separates the mate totals. In 5.2 there is no filtered counter for the average error rate. An input/output difference can occur while every reported filter counter is null. Use original FASTQ and the actual output to identify retained records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bins",
            "label": "Demultiplexed FASTQ or FASTA files",
            "doc": "Read the files produced by substituting adapter names in the template. Unknown bins may be present. Some combinations can create empty output files, so inspect the records inside each bin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "info",
            "label": "Match and auxiliary tables",
            "doc": "Read the paths selected by the info, rest and wildcard options. Paired info needs both info options for an R2 table. Rest and wildcard tables can have fewer rows than the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The public option and native output semantics were checked against the release. Only the declared examples and transport forms were exercised. Filesystem layout, output name templates, per-record pairing and adapter grammar also require native validation."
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
      "id": "#stdin",
      "class": "CommandLineTool",
      "label": "Read Cutadapt input from a finite stream",
      "doc": "The launcher sends a dash as the first native operand. CWL opens stream_source as stdin. For a separate R2 file its path comes immediately after the dash. The sequence source can instead contain alternating mates when interleaved is selected.",
      "baseCommand": [
        "taf-cutadapt",
        "cutadapt",
        "-"
      ],
      "inputs": [
        {
          "id": "cores",
          "label": "Worker cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-j"
          },
          "doc": "Purpose: Select the number of processing cores for this run.\nValue: A nonnegative integer count. Zero detects available cores. Equivalent spelling: --cores.\nIf omitted: Use one processing core.\nConditions: Compression threads and effective CPU availability also depend on the runtime.\nExample: 2 processes the paired fixture with two cores.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j",
            "long": "--cores"
          }
        },
        {
          "id": "back",
          "label": "R1 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for this 3-prime adapter in a single read or R1 and trim from the match through the end.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --adapter.\nIf omitted: Skip this 3-prime specification.\nConditions: A trailing $ anchors a match to the read end.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--adapter"
          }
        },
        {
          "id": "quality",
          "label": "Quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Trim low-quality ends before the adapter search.\nValue: One 3-prime Phred cutoff or two comma-separated cutoffs in 5-prime,3-prime order. Equivalent spelling: --quality-cutoff.\nIf omitted: Apply no ordinary quality trimming to R1. R2 inherits R1 unless -Q is supplied.\nConditions: Input must carry suitable quality scores. Zero disables trimming at the specified end.\nExample: 10,20",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quality-cutoff"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 84,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads shorter than the cutoff or route them to the short-output files.\nValue: A base count. Paired data also accept R1:R2, R1:, or :R2 as one argument. Equivalent spelling: --minimum-length.\nIf omitted: Apply no lower length filter.\nConditions: With one cutoff, it applies to both mates. Pair-filter governs which failing mates remove a pair.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-m",
            "long": "--minimum-length"
          }
        },
        {
          "id": "maximum",
          "label": "Maximum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 87,
            "prefix": "-M",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads longer than the cutoff or write them to the long-output files.\nValue: A base count or paired R1:R2, R1:, or :R2. Equivalent spelling: --maximum-length.\nIf omitted: Apply no upper length filter.\nConditions: Single-end data take one cutoff.\nExample: 7:6 on paired input.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--maximum-length"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress the text report",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress progress and the ordinary report while retaining errors, selected sequence outputs and named JSON.\nValue: A switch taking no argument.\nIf omitted: Print the usual status and report.\nConditions: Cannot be combined with an explicit --report selection.\nExample: Enable quiet with --json report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "report",
          "label": "Text report style",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "full",
                "minimal"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 111,
            "prefix": "--report"
          },
          "doc": "Purpose: Choose the detailed text report or a compact tab-separated summary.\nValue: full gives detailed statistics. minimal gives a header and data row with input and output metrics.\nIf omitted: Print the full report unless quiet is enabled.\nConditions: The report uses stderr when sequence output occupies stdout and usually stdout for named output.\nExample: minimal",
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          }
        },
        {
          "id": "json_report",
          "label": "Structured run report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 114,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write metrics, adapter details and the effective command arguments to JSON.\nValue: New output path, conventionally ending in .cutadapt.json.\nIf omitted: Do not create a JSON report.\nConditions: In paired input read_counts uses pairs and basepair_counts separates the mates. Select a unique writable filename.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "output",
          "label": "Main sequence output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 117,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write processed sequences to the named output, or to sample files selected by the adapter name placeholders.\nValue: Relative output name, - for stdout, or a template with {name} or the paired {name1} and {name2}. Recognized compressed suffixes select compression. Equivalent spelling: --output.\nIf omitted: Single-end sequences go to stdout and text reporting goes to stderr.\nConditions: Supply a distinct writable path. For separate mate outputs provide -p. Use matching templates for both mates when demultiplexing.\nExample: trimmed.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "back2",
          "label": "R2 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 144,
            "prefix": "-A",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Search for this adapter in R2 and process the match and downstream bases.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order.\nIf omitted: Skip this R2 3-prime specification.\nConditions: Requires paired input with an appropriate output layout.\nExample: CCTTCC",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "quality2",
          "label": "R2 quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 156,
            "prefix": "-Q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the inherited R1 trimming cutoffs specifically for R2.\nValue: One 3-prime cutoff or one 5-prime,3-prime pair, in Phred units.\nIf omitted: Inherit the R1 cutoffs.\nConditions: Use 0 to disable inherited trimming on R2. Requires paired input.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "paired_output",
          "label": "Main R2 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 162,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write R2 in step with the records written for R1.\nValue: Distinct writable output name or matching demultiplexing template. Equivalent spelling: --paired-output.\nIf omitted: Single-end data use no R2 path. Interleaved output combines the two mates in one stream or file.\nConditions: Without interleaving, paired processing needs both -o and -p and two input files.\nExample: out.2.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--paired-output"
          }
        },
        {
          "id": "pair_filter",
          "label": "Mate criterion for filtering",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "any",
                "both",
                "first"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 171,
            "prefix": "--pair-filter"
          },
          "doc": "Purpose: Choose how the two mate decisions remove or redirect the entire pair.\nValue: any filters if either mate meets the criterion, both requires both, first uses R1.\nIf omitted: Use any. For untrimmed filtering with adapters provided on only one side, the release uses both.\nConditions: Read counts in the paired report count pairs. The override for one-sided adapter searches also applies to ordinary untrimmed diversion.\nExample: both",
          "taffish:cli": {
            "origin": "local",
            "long": "--pair-filter"
          }
        },
        {
          "id": "interleaved",
          "label": "Read or write alternating mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 174,
            "prefix": "--interleaved"
          },
          "doc": "Purpose: Treat one input as interleaved, or combine paired output records in R1,R2 order when there is no separate R2 output.\nValue: A switch taking no argument.\nIf omitted: Use separate files for paired data.\nConditions: One interleaved input can produce two named files. Two input files can produce one interleaved output. Mate names and order must agree.\nExample: Enable interleaved for interleaved.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interleaved"
          }
        },
        {
          "id": "mate",
          "label": "Second mate file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide R2 for paired input split across two resources.\nValue: One readable FASTQ or FASTA in the same read-pair order as R1.\nIf omitted: Use single-end input, or an interleaved file when interleaved mode is selected.\nConditions: Supply two separate primary outputs or select interleaved output. Only one native operand can consume the finite stdin stream.\nExample: right.fq"
        },
        {
          "id": "stream_source",
          "label": "Finite input for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Connect the file's bytes to the native standard input stream. This resource is opened by CWL and contributes no additional positional filename.\nValue: A finite uncompressed FASTQ or FASTA. For interleaved mode supply alternating R1 and R2 records.\nIf omitted: This specific CWL stream adapter requires the source File.\nConditions: A terminal can provide a finite pipe. The filename of this source does not select decompression for a native dash.\nExample: interleaved.fq for an interleaved run or a FASTQ of one mate for a two-input run."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics or report",
          "doc": "Native standard error, including the text report when data use stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequence_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named primary, diverted and demultiplexed sequences",
          "doc": "Inspect primary outputs, diverted reads and sample bins by the filenames selected in the job. Files with standard sequence and compression extensions are collected, even when empty.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fna",
              "*/*.fna",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fq.bz2",
              "*/*.fq.bz2",
              "*.fq.xz",
              "*/*.fq.xz",
              "*.fq.zst",
              "*/*.fq.zst",
              "*.fastq.gz",
              "*/*.fastq.gz",
              "*.fastq.bz2",
              "*/*.fastq.bz2",
              "*.fastq.xz",
              "*/*.fastq.xz",
              "*.fastq.zst",
              "*/*.fastq.zst",
              "*.fa.gz",
              "*/*.fa.gz",
              "*.fa.bz2",
              "*/*.fa.bz2",
              "*.fa.xz",
              "*/*.fa.xz",
              "*.fa.zst",
              "*/*.fa.zst",
              "*.fasta.gz",
              "*/*.fasta.gz",
              "*.fasta.bz2",
              "*/*.fasta.bz2",
              "*.fasta.xz",
              "*/*.fasta.xz",
              "*.fasta.zst",
              "*/*.fasta.zst",
              "*.fna.gz",
              "*/*.fna.gz",
              "*.fna.bz2",
              "*/*.fna.bz2",
              "*.fna.xz",
              "*/*.fna.xz",
              "*.fna.zst",
              "*/*.fna.zst"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named JSON reports",
          "doc": "Named machine-readable reports in the working directory or an immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "table_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Match information and other text files",
          "doc": "Match information tables, remaining sequence and observed wildcard bases in files with these extensions.",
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
          "doc": "Read a finite uncompressed sequence stream at the native dash. CWL connects the specified File to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text."
        },
        "stderr": {
          "role": "mixed",
          "doc": "When reads go to stdout, read the human report here. Errors and warnings can appear here. The no-arguments native usage exits 2 and prints to stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Seven unadvertised maintainer or compatibility options are outside the public help. The native per-adapter semicolon grammar cannot pass through this profile's quoted-word encoding. A file: resource in free text must already be visible. The typed staged 3-prime adapter File uses a transport-safe path.",
          "This convenience form binds the listed tasks. The cutadapt entry documents the complete set of public native option definitions."
        ],
        "missingOutputs": [
          "Standard output and error are captured separately. Named files with the documented suffixes in the output directory or one immediate subdirectory are collected. Other suffixes, deeper, hidden or external paths require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "cores"
              },
              {
                "input": "back"
              },
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "quiet"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back2"
              },
              {
                "input": "quality2"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "interleaved"
              },
              {
                "input": "mate"
              },
              {
                "input": "stream_source"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "cores-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cores"
              },
              "value": 0
            },
            "doc": "The native lower bound for cores is 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cores"
              }
            }
          },
          {
            "key": "quiet-report",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "quiet"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit report style conflicts with quiet mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "report"
              }
            }
          },
          {
            "key": "two-mate-outputs",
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
                        "input": "output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "output"
                        },
                        "value": ""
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
                        "input": "paired_output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "paired_output"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Separate non-interleaved mates require both -o and -p with distinct destinations.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mate"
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
                          "input": "interleaved"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "interleaved"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "second-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "mate"
              }
            },
            "doc": "Separate mate-specific processing requires a second input file when interleaving is off.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "interleaved"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "interleaved"
                        },
                        "value": true
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pair_filter"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "paired_output"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": ""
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
                            "input": "quality2"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "quality2"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "stdout",
            "label": "Process a finite stream to stdout",
            "doc": "Connect finite uncompressed FASTQ to the native dash and read the sequence result from capture.stdout. The report arrives on capture.stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "back"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "back"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect finite uncompressed FASTQ to the native dash and read the sequence result from capture.stdout. The report arrives on capture.stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "single.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/stream-stdin-stdout/result.json"
            ]
          },
          {
            "key": "save",
            "label": "Trim a finite single-end stream to a file",
            "doc": "Connect the file's bytes to stdin. Supply the adapter and output name. The resulting reads match direct named-file input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "stream_source"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect the file's bytes to stdin. Supply the adapter and output name. The resulting reads match direct named-file input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "single.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/single-stdin/result.json"
            ]
          },
          {
            "key": "paired",
            "label": "Supply R1 through a finite stream",
            "doc": "Connect R1 on stdin and stage the R2 mate as a file. Give both primary output names and maintain matching identifiers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect R1 on stdin and stage the R2 mate as a file. Give both primary output names and maintain matching identifiers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "left.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/paired-stdin/result.json"
            ]
          },
          {
            "key": "interleaved",
            "label": "Stream both mates interleaved",
            "doc": "Connect a finite alternating-mate stream and select interleaved. Two output filenames recover the separate mate files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "stream_source"
              }
            ],
            "common": [
              {
                "input": "interleaved"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect a finite alternating-mate stream and select interleaved. Two output filenames recover the separate mate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "interleaved.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "interleaved.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interleaved",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "interleaved"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "interleaved"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/interleaved-stdin/result.json"
            ]
          },
          {
            "key": "stream-quality",
            "label": "Filter a finite FASTQ by quality and length",
            "doc": "Trim the streamed FASTQ and apply length bounds. Write processed records, a minimal text report and a structured JSON report with the selected core count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "cores"
              },
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "stream_source"
              }
            ],
            "common": [
              {
                "input": "cores"
              },
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Trim the streamed FASTQ and apply length bounds. Write processed records, a minimal text report and a structured JSON report with the selected core count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "quality.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cores"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "quality"
                    },
                    "value": "20"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "maximum"
                    },
                    "value": "8"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fq"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "quality"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "minimum"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "json_report"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/stream-quality/result.json"
            ]
          },
          {
            "key": "stream-pair-filter",
            "label": "Filter separate mates with R1 on stdin",
            "doc": "Stream R1 and stage R2. Use different quality cutoffs and a first-mate length filter, then read the mate files and JSON written in quiet mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "minimum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "mate"
              }
            ],
            "common": [
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "minimum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "mate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stream R1 and stage R2. Use different quality cutoffs and a first-mate length filter, then read the mate files and JSON written in quiet mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "filter.1.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "quality"
                    },
                    "value": "12"
                  },
                  {
                    "ref": {
                      "input": "quality2"
                    },
                    "value": "5"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "4"
                  },
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "first"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "mate"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.2.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-pair-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mate"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pair_filter"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/stream-pair-filter/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr and the process exit status. A sequence stream on stdout redirects the text report to stderr. Native no-argument usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Processed reads",
            "doc": "The primary FASTA or FASTQ is at -o, with -p for a separate R2. In single-end mode it goes to stdout when -o is absent. Paired interleaved files contain successive R1/R2 records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diversions",
            "label": "Filtered reads",
            "doc": "Length and unmatched side outputs use the exact selected names. Paired non-interleaved diversion uses two files. Main output counts can exclude records saved in a side file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "json",
            "label": "Cutadapt JSON report",
            "doc": "Read the path given to --json. read_counts counts single reads or read pairs according to input.paired. basepair_counts separates the mate totals. In 5.2 there is no filtered counter for the average error rate. An input/output difference can occur while every reported filter counter is null. Use original FASTQ and the actual output to identify retained records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bins",
            "label": "Demultiplexed FASTQ or FASTA files",
            "doc": "Read the files produced by substituting adapter names in the template. Unknown bins may be present. Some combinations can create empty output files, so inspect the records inside each bin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "info",
            "label": "Match and auxiliary tables",
            "doc": "Read the paths selected by the info, rest and wildcard options. Paired info needs both info options for an R2 table. Rest and wildcard tables can have fewer rows than the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The public option and native output semantics were checked against the release. Only the declared examples and transport forms were exercised. Filesystem layout, output name templates, per-record pairing and adapter grammar also require native validation."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)",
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
      "id": "#stdin-mate",
      "class": "CommandLineTool",
      "label": "Stream the second mate",
      "doc": "Connect a finite R2 FASTQ to stdin, stage R1 as a file and supply the literal dash as the second operand. The read names in both sources must agree. The full native parameter inventory is in the cutadapt form.",
      "baseCommand": [
        "taf-cutadapt",
        "cutadapt"
      ],
      "inputs": [
        {
          "id": "cores",
          "label": "Worker cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-j"
          },
          "doc": "Purpose: Select the number of processing cores for this run.\nValue: A nonnegative integer count. Zero detects available cores. Equivalent spelling: --cores.\nIf omitted: Use one processing core.\nConditions: Compression threads and effective CPU availability also depend on the runtime.\nExample: 2 processes the paired fixture with two cores.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j",
            "long": "--cores"
          }
        },
        {
          "id": "back",
          "label": "R1 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for this 3-prime adapter in a single read or R1 and trim from the match through the end.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --adapter.\nIf omitted: Skip this 3-prime specification.\nConditions: A trailing $ anchors a match to the read end.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--adapter"
          }
        },
        {
          "id": "quality",
          "label": "Quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Trim low-quality ends before the adapter search.\nValue: One 3-prime Phred cutoff or two comma-separated cutoffs in 5-prime,3-prime order. Equivalent spelling: --quality-cutoff.\nIf omitted: Apply no ordinary quality trimming to R1. R2 inherits R1 unless -Q is supplied.\nConditions: Input must carry suitable quality scores. Zero disables trimming at the specified end.\nExample: 10,20",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quality-cutoff"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 84,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads shorter than the cutoff or route them to the short-output files.\nValue: A base count. Paired data also accept R1:R2, R1:, or :R2 as one argument. Equivalent spelling: --minimum-length.\nIf omitted: Apply no lower length filter.\nConditions: With one cutoff, it applies to both mates. Pair-filter governs which failing mates remove a pair.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-m",
            "long": "--minimum-length"
          }
        },
        {
          "id": "maximum",
          "label": "Maximum retained read length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 87,
            "prefix": "-M",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter processed reads longer than the cutoff or write them to the long-output files.\nValue: A base count or paired R1:R2, R1:, or :R2. Equivalent spelling: --maximum-length.\nIf omitted: Apply no upper length filter.\nConditions: Single-end data take one cutoff.\nExample: 7:6 on paired input.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--maximum-length"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress the text report",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 108,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress progress and the ordinary report while retaining errors, selected sequence outputs and named JSON.\nValue: A switch taking no argument.\nIf omitted: Print the usual status and report.\nConditions: Cannot be combined with an explicit --report selection.\nExample: Enable quiet with --json report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "report",
          "label": "Text report style",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "full",
                "minimal"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 111,
            "prefix": "--report"
          },
          "doc": "Purpose: Choose the detailed text report or a compact tab-separated summary.\nValue: full gives detailed statistics. minimal gives a header and data row with input and output metrics.\nIf omitted: Print the full report unless quiet is enabled.\nConditions: The report uses stderr when sequence output occupies stdout and usually stdout for named output.\nExample: minimal",
          "taffish:cli": {
            "origin": "local",
            "long": "--report"
          }
        },
        {
          "id": "json_report",
          "label": "Structured run report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 114,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write metrics, adapter details and the effective command arguments to JSON.\nValue: New output path, conventionally ending in .cutadapt.json.\nIf omitted: Do not create a JSON report.\nConditions: In paired input read_counts uses pairs and basepair_counts separates the mates. Select a unique writable filename.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "output",
          "label": "Main sequence output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 117,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write processed sequences to the named output, or to sample files selected by the adapter name placeholders.\nValue: Relative output name, - for stdout, or a template with {name} or the paired {name1} and {name2}. Recognized compressed suffixes select compression. Equivalent spelling: --output.\nIf omitted: Single-end sequences go to stdout and text reporting goes to stderr.\nConditions: Supply a distinct writable path. For separate mate outputs provide -p. Use matching templates for both mates when demultiplexing.\nExample: trimmed.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "back2",
          "label": "R2 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 144,
            "prefix": "-A",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Search for this adapter in R2 and process the match and downstream bases.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order.\nIf omitted: Skip this R2 3-prime specification.\nConditions: Requires paired input with an appropriate output layout.\nExample: CCTTCC",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "quality2",
          "label": "R2 quality cutoffs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 156,
            "prefix": "-Q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the inherited R1 trimming cutoffs specifically for R2.\nValue: One 3-prime cutoff or one 5-prime,3-prime pair, in Phred units.\nIf omitted: Inherit the R1 cutoffs.\nConditions: Use 0 to disable inherited trimming on R2. Requires paired input.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "paired_output",
          "label": "Main R2 output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 162,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write R2 in step with the records written for R1.\nValue: Distinct writable output name or matching demultiplexing template. Equivalent spelling: --paired-output.\nIf omitted: Single-end data use no R2 path. Interleaved output combines the two mates in one stream or file.\nConditions: Without interleaving, paired processing needs both -o and -p and two input files.\nExample: out.2.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--paired-output"
          }
        },
        {
          "id": "pair_filter",
          "label": "Mate criterion for filtering",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "any",
                "both",
                "first"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 171,
            "prefix": "--pair-filter"
          },
          "doc": "Purpose: Choose how the two mate decisions remove or redirect the entire pair.\nValue: any filters if either mate meets the criterion, both requires both, first uses R1.\nIf omitted: Use any. For untrimmed filtering with adapters provided on only one side, the release uses both.\nConditions: Read counts in the paired report count pairs. The override for one-sided adapter searches also applies to ordinary untrimmed diversion.\nExample: both",
          "taffish:cli": {
            "origin": "local",
            "long": "--pair-filter"
          }
        },
        {
          "id": "interleaved",
          "label": "Read or write alternating mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 174,
            "prefix": "--interleaved"
          },
          "doc": "Purpose: Treat one input as interleaved, or combine paired output records in R1,R2 order when there is no separate R2 output.\nValue: A switch taking no argument.\nIf omitted: Use separate files for paired data.\nConditions: One interleaved input can produce two named files. Two input files can produce one interleaved output. Mate names and order must agree.\nExample: Enable interleaved for interleaved.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--interleaved"
          }
        },
        {
          "id": "reads",
          "label": "Input reads or first mate",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 400,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a readable FASTQ or FASTA. In separate paired data this is R1. In interleaved mode it can hold alternating mates.\nValue: One File. A filename suffix selects input decompression for supported compression formats.\nIf omitted: A data run needs read input. Native help and version do not need sequence data.\nConditions: For pairs, provide concordant identifiers in the same order. Use a stream form when the native operand is a dash.\nExample: single.fq for single-end data or left.fq for R1."
        },
        {
          "id": "stdin_word",
          "label": "R2 standard-input operand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 401,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place the native dash after the named R1 file, so Cutadapt reads its second mate from stdin.\nValue: The literal single character -. The finite stream source supplies the actual bytes.\nIf omitted: This R2 stream form needs the dash to select its input method.\nConditions: Use alongside the R1 file and the paired output paths.\nExample: -"
        },
        {
          "id": "stream_source",
          "label": "Finite input for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Connect the file's bytes to the native standard input stream. This resource is opened by CWL and contributes no additional positional filename.\nValue: A finite uncompressed FASTQ or FASTA. For interleaved mode supply alternating R1 and R2 records.\nIf omitted: This specific CWL stream adapter requires the source File.\nConditions: A terminal can provide a finite pipe. The filename of this source does not select decompression for a native dash.\nExample: interleaved.fq for an interleaved run or a FASTQ of one mate for a two-input run."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics or report",
          "doc": "Native standard error, including the text report when data use stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequence_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named primary, diverted and demultiplexed sequences",
          "doc": "Inspect primary outputs, diverted reads and sample bins by the filenames selected in the job. Files with standard sequence and compression extensions are collected, even when empty.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fna",
              "*/*.fna",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fq.bz2",
              "*/*.fq.bz2",
              "*.fq.xz",
              "*/*.fq.xz",
              "*.fq.zst",
              "*/*.fq.zst",
              "*.fastq.gz",
              "*/*.fastq.gz",
              "*.fastq.bz2",
              "*/*.fastq.bz2",
              "*.fastq.xz",
              "*/*.fastq.xz",
              "*.fastq.zst",
              "*/*.fastq.zst",
              "*.fa.gz",
              "*/*.fa.gz",
              "*.fa.bz2",
              "*/*.fa.bz2",
              "*.fa.xz",
              "*/*.fa.xz",
              "*.fa.zst",
              "*/*.fa.zst",
              "*.fasta.gz",
              "*/*.fasta.gz",
              "*.fasta.bz2",
              "*/*.fasta.bz2",
              "*.fasta.xz",
              "*/*.fasta.xz",
              "*.fasta.zst",
              "*/*.fasta.zst",
              "*.fna.gz",
              "*/*.fna.gz",
              "*.fna.bz2",
              "*/*.fna.bz2",
              "*.fna.xz",
              "*/*.fna.xz",
              "*.fna.zst",
              "*/*.fna.zst"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named JSON reports",
          "doc": "Named machine-readable reports in the working directory or an immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "table_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Match information and other text files",
          "doc": "Match information tables, remaining sequence and observed wildcard bases in files with these extensions.",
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
          "doc": "Read a finite uncompressed sequence stream at the native dash. CWL connects the specified File to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text."
        },
        "stderr": {
          "role": "mixed",
          "doc": "When reads go to stdout, read the human report here. Errors and warnings can appear here. The no-arguments native usage exits 2 and prints to stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Seven unadvertised maintainer or compatibility options are outside the public help. The native per-adapter semicolon grammar cannot pass through this profile's quoted-word encoding. A file: resource in free text must already be visible. The typed staged 3-prime adapter File uses a transport-safe path.",
          "This convenience form binds the listed tasks. The cutadapt entry documents the complete set of public native option definitions."
        ],
        "missingOutputs": [
          "Standard output and error are captured separately. Named files with the documented suffixes in the output directory or one immediate subdirectory are collected. Other suffixes, deeper, hidden or external paths require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "cores"
              },
              {
                "input": "back"
              },
              {
                "input": "quality"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "quiet"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "back2"
              },
              {
                "input": "quality2"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "interleaved"
              },
              {
                "input": "reads"
              },
              {
                "input": "stdin_word"
              },
              {
                "input": "stream_source"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "read-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reads"
              }
            },
            "doc": "A processing run needs at least one sequence input.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "r2-dash",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stdin_word"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stdin_word"
                  },
                  "value": "-"
                }
              ]
            },
            "doc": "Select the native dash for the R2 stream after the R1 file.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cores-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "cores"
              },
              "value": 0
            },
            "doc": "The native lower bound for cores is 0.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cores"
              }
            }
          },
          {
            "key": "quiet-report",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "quiet"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit report style conflicts with quiet mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "report"
              }
            }
          },
          {
            "key": "stream-outputs",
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
                        "input": "output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "output"
                        },
                        "value": ""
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
                        "input": "paired_output"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "paired_output"
                        },
                        "value": ""
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Separate R1 and R2 streams require two outputs unless writing interleaved reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "interleaved"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "paired",
            "label": "Supply R2 through a finite stream",
            "doc": "Stage the R1 FASTQ. Give the second native operand as a single dash and connect the R2 file to stdin. The named output sequences match the two-file run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage the R1 FASTQ. Give the second native operand as a single dash and connect the R2 file to stdin. The named output sequences match the two-file run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "right.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdin_word"
                    },
                    "value": "-"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_word"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_word"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/second-stdin/result.json"
            ]
          },
          {
            "key": "stream-pair-filter",
            "label": "Filter separate mates with R2 on stdin",
            "doc": "Apply independent mate cutoffs and paired length filters with R2 on stdin. Write separate mate outputs, JSON and a minimal text report. Read counts refer to pairs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "cores"
              },
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              }
            ],
            "common": [
              {
                "input": "cores"
              },
              {
                "input": "quality"
              },
              {
                "input": "quality2"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              },
              {
                "input": "pair_filter"
              },
              {
                "input": "report"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "paired_output"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Apply independent mate cutoffs and paired length filters with R2 on stdin. Write separate mate outputs, JSON and a minimal text report. Read counts refer to pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "filter.2.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cores"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "quality"
                    },
                    "value": "12"
                  },
                  {
                    "ref": {
                      "input": "quality2"
                    },
                    "value": "5"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": "4"
                  },
                  {
                    "ref": {
                      "input": "maximum"
                    },
                    "value": "7"
                  },
                  {
                    "ref": {
                      "input": "pair_filter"
                    },
                    "value": "both"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "minimal"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.1.fq"
                  },
                  {
                    "ref": {
                      "input": "paired_output"
                    },
                    "value": "out.2.fq"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdin_word"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-pair-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_word"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_word"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "quality2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pair_filter"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "paired_output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "paired_output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "paired_output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/r2-pair-filter/result.json"
            ]
          },
          {
            "key": "interleaved-out",
            "label": "Write interleaved pairs while streaming R2",
            "doc": "Read a staged R1 and a matching R2 stream and write all pairs to one FASTQ. Quiet mode suppresses the ordinary status report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply the finite uncompressed read stream indicated by stream_source."
            },
            "inputs": [
              {
                "input": "interleaved"
              },
              {
                "input": "quiet"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              },
              {
                "input": "paired_output"
              }
            ],
            "common": [
              {
                "input": "interleaved"
              },
              {
                "input": "quiet"
              },
              {
                "input": "output"
              },
              {
                "input": "back"
              },
              {
                "input": "back2"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "stdin_word"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a staged R1 and a matching R2 stream and write all pairs to one FASTQ. Quiet mode suppresses the ordinary status report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "right.fq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "interleaved"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "pairs.fq"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "back2"
                    },
                    "value": "CCTTCC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdin_word"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interleaved-out",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_word"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_word"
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
                            "input": "interleaved"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "interleaved"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "paired_output"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-03/runs/r2-stream-interleaved/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr and the process exit status. A sequence stream on stdout redirects the text report to stderr. Native no-argument usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Processed reads",
            "doc": "The primary FASTA or FASTQ is at -o, with -p for a separate R2. In single-end mode it goes to stdout when -o is absent. Paired interleaved files contain successive R1/R2 records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diversions",
            "label": "Filtered reads",
            "doc": "Length and unmatched side outputs use the exact selected names. Paired non-interleaved diversion uses two files. Main output counts can exclude records saved in a side file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "json",
            "label": "Cutadapt JSON report",
            "doc": "Read the path given to --json. read_counts counts single reads or read pairs according to input.paired. basepair_counts separates the mate totals. In 5.2 there is no filtered counter for the average error rate. An input/output difference can occur while every reported filter counter is null. Use original FASTQ and the actual output to identify retained records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bins",
            "label": "Demultiplexed FASTQ or FASTA files",
            "doc": "Read the files produced by substituting adapter names in the template. Unknown bins may be present. Some combinations can create empty output files, so inspect the records inside each bin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "info",
            "label": "Match and auxiliary tables",
            "doc": "Read the paths selected by the info, rest and wildcard options. Paired info needs both info options for an R2 table. Rest and wildcard tables can have fewer rows than the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The public option and native output semantics were checked against the release. Only the declared examples and transport forms were exercised. Filesystem layout, output name templates, per-record pairing and adapter grammar also require native validation."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)",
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
      "id": "#module",
      "class": "CommandLineTool",
      "label": "Run the Cutadapt module",
      "doc": "The published python -m cutadapt route invokes the same Cutadapt 5.2 command. This form binds common single-end trimming and native queries. Other operations have typed fields in the cutadapt form.",
      "baseCommand": [
        "taf-cutadapt",
        "python",
        "-m",
        "cutadapt"
      ],
      "inputs": [
        {
          "id": "native_help",
          "label": "Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "prefix": "-h"
          },
          "doc": "Purpose: Print Cutadapt's usage and option groups to stdout and exit.\nValue: A switch taking no argument. Equivalent spelling: --help.\nIf omitted: Continue with the selected data operation.\nConditions: No reads are required. The host's bare --help shows the package page.\nExample: Enable native help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "native_version",
          "label": "Read upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream release number to stdout and exit.\nValue: A switch taking no argument.\nIf omitted: Continue parsing the data operation.\nConditions: No reads are required. The packaged wrapper version includes -r1.\nExample: Enable native version to read 5.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "back",
          "label": "R1 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for this 3-prime adapter in a single read or R1 and trim from the match through the end.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --adapter.\nIf omitted: Skip this 3-prime specification.\nConditions: A trailing $ anchors a match to the read end.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--adapter"
          }
        },
        {
          "id": "json_report",
          "label": "Structured run report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 114,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write metrics, adapter details and the effective command arguments to JSON.\nValue: New output path, conventionally ending in .cutadapt.json.\nIf omitted: Do not create a JSON report.\nConditions: In paired input read_counts uses pairs and basepair_counts separates the mates. Select a unique writable filename.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "output",
          "label": "Main sequence output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 117,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write processed sequences to the named output, or to sample files selected by the adapter name placeholders.\nValue: Relative output name, - for stdout, or a template with {name} or the paired {name1} and {name2}. Recognized compressed suffixes select compression. Equivalent spelling: --output.\nIf omitted: Single-end sequences go to stdout and text reporting goes to stderr.\nConditions: Supply a distinct writable path. For separate mate outputs provide -p. Use matching templates for both mates when demultiplexing.\nExample: trimmed.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "reads",
          "label": "Input reads or first mate",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 400,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a readable FASTQ or FASTA. In separate paired data this is R1. In interleaved mode it can hold alternating mates.\nValue: One File. A filename suffix selects input decompression for supported compression formats.\nIf omitted: A data run needs read input. Native help and version do not need sequence data.\nConditions: For pairs, provide concordant identifiers in the same order. Use a stream form when the native operand is a dash.\nExample: single.fq for single-end data or left.fq for R1."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics or report",
          "doc": "Native standard error, including the text report when data use stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequence_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named primary, diverted and demultiplexed sequences",
          "doc": "Inspect primary outputs, diverted reads and sample bins by the filenames selected in the job. Files with standard sequence and compression extensions are collected, even when empty.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fna",
              "*/*.fna",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fq.bz2",
              "*/*.fq.bz2",
              "*.fq.xz",
              "*/*.fq.xz",
              "*.fq.zst",
              "*/*.fq.zst",
              "*.fastq.gz",
              "*/*.fastq.gz",
              "*.fastq.bz2",
              "*/*.fastq.bz2",
              "*.fastq.xz",
              "*/*.fastq.xz",
              "*.fastq.zst",
              "*/*.fastq.zst",
              "*.fa.gz",
              "*/*.fa.gz",
              "*.fa.bz2",
              "*/*.fa.bz2",
              "*.fa.xz",
              "*/*.fa.xz",
              "*.fa.zst",
              "*/*.fa.zst",
              "*.fasta.gz",
              "*/*.fasta.gz",
              "*.fasta.bz2",
              "*/*.fasta.bz2",
              "*.fasta.xz",
              "*/*.fasta.xz",
              "*.fasta.zst",
              "*/*.fasta.zst",
              "*.fna.gz",
              "*/*.fna.gz",
              "*.fna.bz2",
              "*/*.fna.bz2",
              "*.fna.xz",
              "*/*.fna.xz",
              "*.fna.zst",
              "*/*.fna.zst"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named JSON reports",
          "doc": "Named machine-readable reports in the working directory or an immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "table_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Match information and other text files",
          "doc": "Match information tables, remaining sequence and observed wildcard bases in files with these extensions.",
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
          "role": "unknown",
          "doc": "Use named files in this form. The dedicated stdin forms connect a finite source to the native dash for the first or second operand."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text."
        },
        "stderr": {
          "role": "mixed",
          "doc": "When reads go to stdout, read the human report here. Errors and warnings can appear here. The no-arguments native usage exits 2 and prints to stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Seven unadvertised maintainer or compatibility options are outside the public help. The native per-adapter semicolon grammar cannot pass through this profile's quoted-word encoding. A file: resource in free text must already be visible. The typed staged 3-prime adapter File uses a transport-safe path.",
          "This convenience form binds the listed tasks. The cutadapt entry documents the complete set of public native option definitions."
        ],
        "missingOutputs": [
          "Standard output and error are captured separately. Named files with the documented suffixes in the output directory or one immediate subdirectory are collected. Other suffixes, deeper, hidden or external paths require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "back"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "read-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reads"
              }
            },
            "doc": "A processing run needs at least one sequence input.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "native_help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_help"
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
                          "input": "native_version"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_version"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "trim",
            "label": "Run the Cutadapt Python module",
            "doc": "Use the package's exact python -m cutadapt alias to trim the reads and save a JSON report. The full parameter and task definitions for this same program are under cutadapt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the package's exact python -m cutadapt alias to trim the reads and save a JSON report. The full parameter and task definitions for this same program are under cutadapt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trim",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/module-file/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Inspect module help",
            "doc": "Read the full native help from the module entry point without supplying reads.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_help"
              }
            ],
            "common": [
              {
                "input": "native_help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the full native help from the module entry point without supplying reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_help"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_version"
                    }
                  }
                },
                "doc": "For this usage, select -h alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Inspect the module version",
            "doc": "Show the installed upstream release through the module entry point.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "native_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Show the installed upstream release through the module entry point.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_version"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit -h. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr and the process exit status. A sequence stream on stdout redirects the text report to stderr. Native no-argument usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Processed reads",
            "doc": "The primary FASTA or FASTQ is at -o, with -p for a separate R2. In single-end mode it goes to stdout when -o is absent. Paired interleaved files contain successive R1/R2 records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diversions",
            "label": "Filtered reads",
            "doc": "Length and unmatched side outputs use the exact selected names. Paired non-interleaved diversion uses two files. Main output counts can exclude records saved in a side file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "json",
            "label": "Cutadapt JSON report",
            "doc": "Read the path given to --json. read_counts counts single reads or read pairs according to input.paired. basepair_counts separates the mate totals. In 5.2 there is no filtered counter for the average error rate. An input/output difference can occur while every reported filter counter is null. Use original FASTQ and the actual output to identify retained records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bins",
            "label": "Demultiplexed FASTQ or FASTA files",
            "doc": "Read the files produced by substituting adapter names in the template. Unknown bins may be present. Some combinations can create empty output files, so inspect the records inside each bin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "info",
            "label": "Match and auxiliary tables",
            "doc": "Read the paths selected by the info, rest and wildcard options. Paired info needs both info options for an R2 table. Rest and wildcard tables can have fewer rows than the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The public option and native output semantics were checked against the release. Only the declared examples and transport forms were exercised. Filesystem layout, output name templates, per-record pairing and adapter grammar also require native validation."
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
      "id": "#default",
      "class": "CommandLineTool",
      "label": "Use the option-leading form",
      "doc": "The wrapper consumes the separator and dispatches a leading native option to Cutadapt. This form binds named single-end trimming and native queries. A bare filename in command mode is interpreted as an executable name. For filename-first data use the explicit cutadapt form.",
      "baseCommand": [
        "taf-cutadapt",
        "--"
      ],
      "inputs": [
        {
          "id": "native_help",
          "label": "Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "prefix": "-h"
          },
          "doc": "Purpose: Print Cutadapt's usage and option groups to stdout and exit.\nValue: A switch taking no argument. Equivalent spelling: --help.\nIf omitted: Continue with the selected data operation.\nConditions: No reads are required. The host's bare --help shows the package page.\nExample: Enable native help.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "native_version",
          "label": "Read upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream release number to stdout and exit.\nValue: A switch taking no argument.\nIf omitted: Continue parsing the data operation.\nConditions: No reads are required. The packaged wrapper version includes -r1.\nExample: Enable native version to read 5.2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "back",
          "label": "R1 3-prime adapter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Look for this 3-prime adapter in a single read or R1 and trim from the match through the end.\nValue: A native adapter specification as one word. Use a sequence, name=sequence, or file:FILE for a visible FASTA. The dedicated ordered list can pass several attached options in original order. Equivalent spelling: --adapter.\nIf omitted: Skip this 3-prime specification.\nConditions: A trailing $ anchors a match to the read end.\nExample: TTAGGC",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--adapter"
          }
        },
        {
          "id": "json_report",
          "label": "Structured run report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 114,
            "prefix": "--json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write metrics, adapter details and the effective command arguments to JSON.\nValue: New output path, conventionally ending in .cutadapt.json.\nIf omitted: Do not create a JSON report.\nConditions: In paired input read_counts uses pairs and basepair_counts separates the mates. Select a unique writable filename.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--json"
          }
        },
        {
          "id": "output",
          "label": "Main sequence output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 117,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write processed sequences to the named output, or to sample files selected by the adapter name placeholders.\nValue: Relative output name, - for stdout, or a template with {name} or the paired {name1} and {name2}. Recognized compressed suffixes select compression. Equivalent spelling: --output.\nIf omitted: Single-end sequences go to stdout and text reporting goes to stderr.\nConditions: Supply a distinct writable path. For separate mate outputs provide -p. Use matching templates for both mates when demultiplexing.\nExample: trimmed.fq",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "reads",
          "label": "Input reads or first mate",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 400,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a readable FASTQ or FASTA. In separate paired data this is R1. In interleaved mode it can hold alternating mates.\nValue: One File. A filename suffix selects input decompression for supported compression formats.\nIf omitted: A data run needs read input. Native help and version do not need sequence data.\nConditions: For pairs, provide concordant identifiers in the same order. Use a stream form when the native operand is a dash.\nExample: single.fq for single-end data or left.fq for R1."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured diagnostics or report",
          "doc": "Native standard error, including the text report when data use stdout.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequence_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named primary, diverted and demultiplexed sequences",
          "doc": "Inspect primary outputs, diverted reads and sample bins by the filenames selected in the job. Files with standard sequence and compression extensions are collected, even when empty.",
          "outputBinding": {
            "glob": [
              "*.fq",
              "*/*.fq",
              "*.fastq",
              "*/*.fastq",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fna",
              "*/*.fna",
              "*.fq.gz",
              "*/*.fq.gz",
              "*.fq.bz2",
              "*/*.fq.bz2",
              "*.fq.xz",
              "*/*.fq.xz",
              "*.fq.zst",
              "*/*.fq.zst",
              "*.fastq.gz",
              "*/*.fastq.gz",
              "*.fastq.bz2",
              "*/*.fastq.bz2",
              "*.fastq.xz",
              "*/*.fastq.xz",
              "*.fastq.zst",
              "*/*.fastq.zst",
              "*.fa.gz",
              "*/*.fa.gz",
              "*.fa.bz2",
              "*/*.fa.bz2",
              "*.fa.xz",
              "*/*.fa.xz",
              "*.fa.zst",
              "*/*.fa.zst",
              "*.fasta.gz",
              "*/*.fasta.gz",
              "*.fasta.bz2",
              "*/*.fasta.bz2",
              "*.fasta.xz",
              "*/*.fasta.xz",
              "*.fasta.zst",
              "*/*.fasta.zst",
              "*.fna.gz",
              "*/*.fna.gz",
              "*.fna.bz2",
              "*/*.fna.bz2",
              "*.fna.xz",
              "*/*.fna.xz",
              "*.fna.zst",
              "*/*.fna.zst"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named JSON reports",
          "doc": "Named machine-readable reports in the working directory or an immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "table_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Match information and other text files",
          "doc": "Match information tables, remaining sequence and observed wildcard bases in files with these extensions.",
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
          "role": "unknown",
          "doc": "Use named files in this form. The dedicated stdin forms connect a finite source to the native dash for the first or second operand."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text."
        },
        "stderr": {
          "role": "mixed",
          "doc": "When reads go to stdout, read the human report here. Errors and warnings can appear here. The no-arguments native usage exits 2 and prints to stdout."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Seven unadvertised maintainer or compatibility options are outside the public help. The native per-adapter semicolon grammar cannot pass through this profile's quoted-word encoding. A file: resource in free text must already be visible. The typed staged 3-prime adapter File uses a transport-safe path.",
          "This convenience form binds the listed tasks. The cutadapt entry documents the complete set of public native option definitions."
        ],
        "missingOutputs": [
          "Standard output and error are captured separately. Named files with the documented suffixes in the output directory or one immediate subdirectory are collected. Other suffixes, deeper, hidden or external paths require separate retrieval."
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
          "evidence": "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md"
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
                "input": "native_help"
              },
              {
                "input": "native_version"
              },
              {
                "input": "back"
              },
              {
                "input": "json_report"
              },
              {
                "input": "output"
              },
              {
                "input": "reads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "read-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reads"
              }
            },
            "doc": "A processing run needs at least one sequence input.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "native_help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_help"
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
                          "input": "native_version"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_version"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            }
          },
          {
            "key": "option-leading",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "back"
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
                    "input": "json_report"
                  }
                }
              ]
            },
            "doc": "After the package separator, the shortcut requires a leading native option. A filename in that position selects command mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "native_help"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_help"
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
                          "input": "native_version"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "native_version"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "trim",
            "label": "Use the option-leading wrapper shortcut",
            "doc": "Start the native arguments with the adapter option after the wrapper separator. The package routes it to Cutadapt. Use the explicit cutadapt form when a filename would be the first argument.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              },
              {
                "input": "native_help"
              },
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "output"
              },
              {
                "input": "json_report"
              },
              {
                "input": "back"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start the native arguments with the adapter option after the wrapper separator. The package routes it to Cutadapt. Use the explicit cutadapt form when a filename would be the first argument.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "trimmed.fq"
                  },
                  {
                    "ref": {
                      "input": "json_report"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "back"
                    },
                    "value": "TTAGGC"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trim",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "back"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "output"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "output"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "output"
                            },
                            "value": "-"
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
                            "op": "defined",
                            "ref": {
                              "input": "native_help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_help"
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
                              "input": "native_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "native_version"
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
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sequences",
              "json"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-01/runs/single-file/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read native help through the wrapper separator",
            "doc": "Send help to the upstream program through the option-leading route. The bare host help has a different destination.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_help"
              }
            ],
            "common": [
              {
                "input": "native_help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Send help to the upstream program through the option-leading route. The bare host help has a different destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_help"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_version"
                    }
                  }
                },
                "doc": "For this usage, select -h alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-h/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the native version through the wrapper separator",
            "doc": "Send the version switch to the upstream program. The response is 5.2.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "native_version"
              }
            ],
            "common": [
              {
                "input": "native_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Send the version switch to the upstream program. The response is 5.2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "native_version"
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
                      "op": "defined",
                      "ref": {
                        "input": "native_version"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "native_version"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "native_help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit -h. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/native-02/runs/native-version/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With named sequence outputs this normally contains the full or minimal run report. When sequence data use stdout, the captured file contains those data. Queries print usage or the upstream version. Quiet mode suppresses ordinary text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr and the process exit status. A sequence stream on stdout redirects the text report to stderr. Native no-argument usage is on stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Processed reads",
            "doc": "The primary FASTA or FASTQ is at -o, with -p for a separate R2. In single-end mode it goes to stdout when -o is absent. Paired interleaved files contain successive R1/R2 records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diversions",
            "label": "Filtered reads",
            "doc": "Length and unmatched side outputs use the exact selected names. Paired non-interleaved diversion uses two files. Main output counts can exclude records saved in a side file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "json",
            "label": "Cutadapt JSON report",
            "doc": "Read the path given to --json. read_counts counts single reads or read pairs according to input.paired. basepair_counts separates the mate totals. In 5.2 there is no filtered counter for the average error rate. An input/output difference can occur while every reported filter counter is null. Use original FASTQ and the actual output to identify retained records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "bins",
            "label": "Demultiplexed FASTQ or FASTA files",
            "doc": "Read the files produced by substituting adapter names in the template. Unknown bins may be present. Some combinations can create empty output files, so inspect the records inside each bin.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "info",
            "label": "Match and auxiliary tables",
            "doc": "Read the paths selected by the info, rest and wildcard options. Paired info needs both info options for an R2 table. Rest and wildcard tables can have fewer rows than the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/image-04/cutadapt/help/stdout",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/upstream-01/source/src/cutadapt/cli.py",
              "../../../../../../logs/bio/tools/cutadapt/5.2-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The public option and native output semantics were checked against the release. Only the declared examples and transport forms were exercised. Filesystem layout, output name templates, per-record pairing and adapter grammar also require native validation."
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
