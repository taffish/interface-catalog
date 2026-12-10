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
  "taffish:entryBasis": "The tagged launcher owns host help, package version and a compile preview. The installed Chromap 0.3.2-r518 executable has one option parser and no subcommands. The package also owns chromap-smoke.sh. Its runtime utilities have separate ownership.",
  "taffish:app": {
    "repository": "https://github.com/taffish/chromap",
    "name": "chromap",
    "version": "0.3.2-r1",
    "command": "taf-chromap"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Chromap task",
      "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well.",
      "baseCommand": [
        "taf-chromap",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well.",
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
          "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics appear on stderr."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#chromap",
            "#smoke"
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
            "label": "Choose a Chromap task",
            "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well.",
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
                "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well.",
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
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read TAFFISH package help on stdout. Choose the Chromap command to build an index or map reads, the package or native version report to identify your runtime, or the packaged smoke test. The host accepts -h as well.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-help/stdout"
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
      "label": "Identify the TAFFISH package",
      "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query.",
      "baseCommand": [
        "taf-chromap",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query.",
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
          "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics appear on stderr."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1"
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
            "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query.",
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
                "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query.",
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
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the wrapper name, repository and full packaging version 0.3.2-r1 on stdout. The host also accepts -v. For 0.3.2-r518 select the native version query.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/host-version/stdout"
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
      "label": "Preview a generated command",
      "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution.",
      "baseCommand": [
        "taf-chromap",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution.",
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
          "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics appear on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form previews the default runner. Additional native argv for a specific preview is available in the terminal."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1"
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
            "label": "Preview a generated command",
            "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution.",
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
                "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution.",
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
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the shell for the default runner on stdout. The preview uses the selected backend. At a terminal append Chromap arguments after --compile to inspect a specific job before execution.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/target/taf-chromap-v0.3.2-r1",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      }
    },
    {
      "id": "#chromap",
      "class": "CommandLineTool",
      "label": "Build a reference index or map chromatin reads",
      "doc": "Build an index once from a reference FASTA. Then map single-end reads, paired reads, barcoded reads or Hi-C contacts using the same reference and its binary index. The explicit chromap word selects the upstream executable. At a terminal option-leading analysis arguments also reach it directly; use taf-chromap -- --help for its native menu. Native help, version and progress go to stderr. With neither --build-index nor read 1, the program prints its menu. The packaged help mentions -H; this release's actual parser rejects that option.",
      "baseCommand": [
        "taf-chromap",
        "chromap"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the option groups compiled into the public help on stderr.\nValue: A switch with no additional value.\nIf omitted: The program chooses the next requested action, or prints help if no action is selected.\nConditions: Help takes precedence over version, indexing and mapping.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the Chromap version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream runtime revision on stderr.\nValue: A switch with no additional value.\nIf omitted: The program selects its normal action.\nConditions: Use the explicit chromap command or the wrapper's first -- to reach native help and version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "build",
          "label": "Build a reference index",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--build-index"
          },
          "doc": "Purpose: Create a binary minimizer index for the supplied reference.\nValue: A switch with no additional value.\nIf omitted: Supplying read 1 selects mapping. Without it or a query, print native help.\nConditions: Provide a reference and a writable output filename. Index building takes precedence over read arguments.\nExample: Enable --build-index.",
          "taffish:cli": {
            "origin": "local",
            "long": "--build-index",
            "short": "-i"
          }
        },
        {
          "id": "ref",
          "label": "Reference sequences",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference used to build the index or against which the reads are mapped.\nValue: A readable reference FASTA. Sequence names and sequence order identify the indexed reference.\nIf omitted: Indexing and mapping both stop with No reference specified.\nConditions: Use the identical reference for the index and all subsequent mapping jobs.\nExample: ref.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--ref"
          }
        },
        {
          "id": "out",
          "label": "Destination for index or mappings",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the binary index or the primary alignment file that Chromap creates.\nValue: A writable path in an existing directory. Choose an extension matching the selected content for CWL collection.\nIf omitted: An indexing or mapping request stops with No output file specified.\nConditions: Choose a fresh, distinct path. The program opens its destination for writing, including when a later step produces no rows.\nExample: mapped.bed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "min_frag",
          "label": "Choose the index parameters from fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--min-frag-length"
          },
          "doc": "Purpose: Set both k and window from the expected shortest fragment at index construction.\nValue: Length in bases. Up to 60 selects 17/7, 61–80 selects 19/10 and above 80 selects 23/11.\nIf omitted: The index starts at k=17 and window=7.\nConditions: Explicit -k or -w overrides the corresponding choice. Read filtering is controlled separately by --min-read-length.\nExample: 81.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-frag-length"
          }
        },
        {
          "id": "kmer",
          "label": "Index k-mer length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-k"
          },
          "doc": "Purpose: Set how many successive reference bases form each minimizer candidate.\nValue: A positive k-mer length in bases. The tested values are 17, 19 and 23.\nIf omitted: Use the fragment-length selection or 17.\nConditions: The mapping engine loads this value from the saved index. Rebuild with a new destination to change it.\nExample: 19.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k",
            "long": "--kmer"
          }
        },
        {
          "id": "window",
          "label": "Index minimizer window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-w"
          },
          "doc": "Purpose: Select one minimizer over a window of successive k-mers.\nValue: A positive window size in k-mers.\nIf omitted: Use the fragment-length selection or 7.\nConditions: The mapping engine reads this value from the saved index.\nExample: 10.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--window"
          }
        },
        {
          "id": "index",
          "label": "Chromap reference index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the binary minimizer index prepared by Chromap.\nValue: A readable binary index built from the same reference supplied with -r.\nIf omitted: A mapping request stops with No index file specified.\nConditions: The reference FASTA remains a separate required input.\nExample: ref.index.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--index"
          }
        },
        {
          "id": "r1",
          "label": "Read 1 or single-end reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select mapping and supply genomic reads for one lane.\nValue: One staged read file. Use FASTA or FASTQ, plain or gzip. Lanes, mates and barcodes must have the same order and corresponding records.\nIf omitted: With no read-1 source, no mapping starts.\nConditions: Use the lane-expression alternative when the job has several visible read-1 lanes.\nExample: read1.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1",
            "long": "--read1"
          }
        },
        {
          "id": "r2",
          "label": "Read 2",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pair each entry of read 1 with a corresponding mate.\nValue: One staged mate file. Use FASTA or FASTQ, plain or gzip. Lanes, mates and barcodes must have the same order and corresponding records.\nIf omitted: Chromap maps single-end reads.\nConditions: Pairs output needs paired reads. Use the same record order as read 1.\nExample: read2.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2",
            "long": "--read2"
          }
        },
        {
          "id": "barcode",
          "label": "Cell barcode reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate each genomic read or pair with its cell barcode.\nValue: One staged barcode read file. Use FASTA or FASTQ, plain or gzip. Lanes, mates and barcodes must have the same order and corresponding records.\nIf omitted: Chromap runs in bulk mode.\nConditions: A supplied whitelist requires barcode reads. Without a whitelist the program reports a warning and skips whitelist correction.\nExample: barcode.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--barcode"
          }
        },
        {
          "id": "r1_lanes",
          "label": "Read 1 across lanes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Map multiple read-1 lanes or a native path expression in their supplied order.\nValue: Give one literal string as the native argument. Separate ordered file paths with commas. Chromap expands a glob in each component. A comma in an actual filename has no quoting convention here. The job must expose every path inside the container; a text field does not stage files.\nIf omitted: A staged read-1 file can select the mapping task.\nConditions: Use an existing shared mount accessible at the example paths. Keep corresponding lane lists in the same order.\nExample: /data/read1.fq,/data/read1-b.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1",
            "long": "--read1"
          }
        },
        {
          "id": "r2_lanes",
          "label": "Read 2 across lanes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "-2",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Match every first-mate lane to its corresponding second-mate lane.\nValue: Give one literal string as the native argument. Separate ordered file paths with commas. Chromap expands a glob in each component. A comma in an actual filename has no quoting convention here. The job must expose every path inside the container; a text field does not stage files.\nIf omitted: Mapping is single-end unless a staged read-2 file is given.\nConditions: Use the same number of ordered lanes as read 1 and make the files visible at runtime.\nExample: /data/read2.fq,/data/read2-b.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2",
            "long": "--read2"
          }
        },
        {
          "id": "bc_lanes",
          "label": "Barcode reads across lanes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a cell barcode per genomic record over multiple lanes.\nValue: Give one literal string as the native argument. Separate ordered file paths with commas. Chromap expands a glob in each component. A comma in an actual filename has no quoting convention here. The job must expose every path inside the container; a text field does not stage files.\nIf omitted: The program uses bulk mode unless a staged barcode file is provided.\nConditions: Match the read-1 lane and record order. The mounted data must include each file.\nExample: /data/barcode.fq,/data/barcode-b.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--barcode"
          }
        },
        {
          "id": "preset",
          "label": "Assay preset",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "atac",
                "chip",
                "hic"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--preset"
          },
          "doc": "Purpose: Apply the assay-specific mapping choices before individual overrides.\nValue: atac selects BED, a 2000 bp insert limit, trimming, cell-level deduplication, Tn5 shift and low memory. chip selects BED, a 2000 bp limit, deduplication and low memory. hic selects pairs, error threshold 4, MAPQ 1, split alignment and low memory.\nIf omitted: Use native defaults with BED output and no preset.\nConditions: Explicit output flags override the format chosen by the preset. Hi-C pairs requires mates; explicit SAM can also be used.\nExample: atac.",
          "taffish:cli": {
            "origin": "local",
            "long": "--preset"
          }
        },
        {
          "id": "split",
          "label": "Split alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--split-alignment"
          },
          "doc": "Purpose: Permit a read to be mapped in segments for Hi-C processing.\nValue: A switch with no additional value.\nIf omitted: Off unless the hic preset selects it.\nConditions: Use for Hi-C reads as directed by the versioned manual.\nExample: Enable --split-alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split-alignment"
          }
        },
        {
          "id": "errors",
          "label": "Maximum alignment errors",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-e"
          },
          "doc": "Purpose: Limit the number of edits allowed when mapping a read.\nValue: An integer number of errors per read.\nIf omitted: Use 8, or 4 with the hic preset.\nConditions: This affects read alignment. Compare resulting rows with the chosen MAPQ filter.\nExample: 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--error-threshold"
          }
        },
        {
          "id": "seeds",
          "label": "Minimum mapping seeds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-s"
          },
          "doc": "Purpose: Require enough reference minimizers to attempt mapping a read.\nValue: An integer count of seeds.\nIf omitted: The native minimum is 2.\nConditions: Operates with the frequency thresholds that discard very common seeds.\nExample: 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--min-num-seeds"
          }
        },
        {
          "id": "freq",
          "label": "Seed frequency thresholds",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-f",
            "itemSeparator": ","
          },
          "doc": "Purpose: Limit the reference frequency of seeds used in the first and rescue seeding passes.\nValue: Two integers in order, first pass then second pass. The binding joins them into one comma-separated word.\nIf omitted: Use 500 and 1000.\nConditions: The program reads both slots. Provide both thresholds for a reproducible call.\nExample: [500, 1000].",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--max-seed-frequencies"
          }
        },
        {
          "id": "insert",
          "label": "Maximum paired insert span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-l"
          },
          "doc": "Purpose: Bound the genomic span of a paired fragment.\nValue: An integer distance in bases.\nIf omitted: Use 1000, or 2000 with atac or chip.\nConditions: Applies to paired-end mapping.\nExample: 2000.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--max-insert-size"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum output MAPQ",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-q"
          },
          "doc": "Purpose: Filter alignments by the mapping quality Chromap assigns.\nValue: An integer from 0 to 60. Zero includes mappings below the usual threshold.\nIf omitted: Use 30, or 1 with the hic preset.\nConditions: Read the alignment file and stderr summary together when few reads pass.\nExample: 0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--MAPQ-threshold"
          }
        },
        {
          "id": "min_read",
          "label": "Shortest read to map",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--min-read-length"
          },
          "doc": "Purpose: Skip reads shorter than the specified length.\nValue: An integer read length in bases.\nIf omitted: Use 30 bases.\nConditions: Controls read filtering during mapping. Index parameters come from the stored reference index.\nExample: 30.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-read-length"
          }
        },
        {
          "id": "trim",
          "label": "Trim overlapping mates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--trim-adapters"
          },
          "doc": "Purpose: Trim 3-prime overhangs when the two mates overlap.\nValue: A switch with no additional value.\nIf omitted: Off except with the atac preset.\nConditions: The documented trimming algorithm uses paired reads.\nExample: Enable --trim-adapters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim-adapters"
          }
        },
        {
          "id": "dedup",
          "label": "Remove PCR duplicates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--remove-pcr-duplicates"
          },
          "doc": "Purpose: Collapse duplicate mappings before writing the alignment output.\nValue: A switch with no additional value.\nIf omitted: Off unless atac or chip enables it.\nConditions: The bulk or cell scope determines which records may be grouped.\nExample: Enable --remove-pcr-duplicates.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-pcr-duplicates"
          }
        },
        {
          "id": "bulk_dedup",
          "label": "Group duplicates across cells",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--remove-pcr-duplicates-at-bulk-level"
          },
          "doc": "Purpose: Use one dataset-wide duplicate comparison for barcoded reads.\nValue: A switch with no additional value.\nIf omitted: Bulk scope is the default unless atac selects cell scope.\nConditions: This selects scope only. Also enable duplicate removal explicitly or with a preset.\nExample: Enable --remove-pcr-duplicates-at-bulk-level.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-pcr-duplicates-at-bulk-level"
          }
        },
        {
          "id": "cell_dedup",
          "label": "Group duplicates per cell",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--remove-pcr-duplicates-at-cell-level"
          },
          "doc": "Purpose: Keep separate duplicate groups for each input barcode.\nValue: A switch with no additional value.\nIf omitted: Bulk scope is the native default; atac chooses cell scope.\nConditions: If both scope flags are supplied, the cell setting is applied last. Duplicate removal itself is separate.\nExample: Enable --remove-pcr-duplicates-at-cell-level.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove-pcr-duplicates-at-cell-level"
          }
        },
        {
          "id": "shift",
          "label": "Shift fragment coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--Tn5-shift"
          },
          "doc": "Purpose: Move forward starts by +4 bases and reverse ends by -5 in fragment output.\nValue: A switch with no additional value.\nIf omitted: Off unless the atac preset selects it.\nConditions: The versioned manual excludes SAM from this coordinate shift.\nExample: Enable --Tn5-shift.",
          "taffish:cli": {
            "origin": "local",
            "long": "--Tn5-shift"
          }
        },
        {
          "id": "low_mem",
          "label": "Use disk-backed mapping storage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--low-mem"
          },
          "doc": "Purpose: Allow temporary mapping files and merge them at completion.\nValue: A switch with no additional value.\nIf omitted: Without a preset, mappings are held in memory. All three presets select low-memory mode.\nConditions: Provide writable scratch space. Temporary files are not final alignment products.\nExample: Enable --low-mem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--low-mem"
          }
        },
        {
          "id": "bc_errors",
          "label": "Barcode correction distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--bc-error-threshold"
          },
          "doc": "Purpose: Consider whitelisted barcodes within the permitted Hamming distance.\nValue: An integer number of barcode mismatches, up to two in the upstream manual.\nIf omitted: Use one mismatch.\nConditions: A barcode file and a matching whitelist give this setting a correction target.\nExample: 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bc-error-threshold"
          }
        },
        {
          "id": "bc_prob",
          "label": "Barcode correction probability",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--bc-probability-threshold"
          },
          "doc": "Purpose: Require sufficient probability to select a whitelist candidate during ambiguous correction.\nValue: A probability between zero and one.\nIf omitted: Use 0.9.\nConditions: Use with barcode reads and a whitelist of the matching barcode length.\nExample: 0.95.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bc-probability-threshold"
          }
        },
        {
          "id": "threads",
          "label": "Mapping worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-t"
          },
          "doc": "Purpose: Select OpenMP workers for read mapping.\nValue: A positive integer number of threads.\nIf omitted: Use one worker.\nConditions: Index construction uses the index implementation's own setup.\nExample: 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--num-threads"
          }
        },
        {
          "id": "frip_params",
          "label": "Estimated FRiP model coefficients (native only)",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--frip-est-params",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change the paired-read model used to estimate FRiP in the QC CSV.\nValue: One native argv word containing five semicolon-separated numbers in intercept, fric, duplicate, unmapped and lowmapq order.\nIf omitted: Paired mapping uses -1.0996;4.2391;3.0164e-05;-2.1087e-04;-5.5825e-05.\nConditions: Leave this field empty in a generated job. The current Core word encoder rejects the mandatory semicolons before the wrapper starts. The fixed native executable accepted the example in a direct argument vector. Paired reads parse exactly five numbers even without a summary. The single-end writer uses its own defaults.\nExample: 0;0;0;0;0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frip-est-params"
          }
        },
        {
          "id": "no_slots",
          "label": "Omit the unique cache-slot column",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--turn-off-num-uniq-cache-slots"
          },
          "doc": "Purpose: Suppress numcacheslots in the paired-end QC CSV.\nValue: A switch with no additional value.\nIf omitted: The paired summary includes that column.\nConditions: Select a summary file. In the single-end path even this switch leaves the column present.\nExample: Enable --turn-off-num-uniq-cache-slots.",
          "taffish:cli": {
            "origin": "local",
            "long": "--turn-off-num-uniq-cache-slots"
          }
        },
        {
          "id": "whitelist",
          "label": "Barcode whitelist",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--barcode-whitelist",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Correct barcode reads against the expected cell sequences.\nValue: One sequence per line in a readable plain or gzip list.\nIf omitted: With barcodes, Chromap warns and skips whitelist correction.\nConditions: Barcode reads must be supplied and lengths must agree.\nExample: whitelist.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-whitelist"
          }
        },
        {
          "id": "layout",
          "label": "Read and barcode segments",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--read-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Identify which portion of each input record is genomic sequence or cell barcode.\nValue: Comma-separated r1, r2 or bc segments with zero-based inclusive start and end. -1 is the last base. An optional minus orientation reverse-complements barcode segments.\nIf omitted: Full input sequences are used in the basic separate-file layout.\nConditions: For an embedded barcode, give the same physical read file for -1 and -b, then specify distinct ranges. Keep sequence and barcode identifiers aligned.\nExample: bc:0:15,r1:0:-1,r2:0:-1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-format"
          }
        },
        {
          "id": "allow_unlisted",
          "label": "Keep mappings from unlisted barcodes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--output-mappings-not-in-whitelist"
          },
          "doc": "Purpose: Include mappings whose barcode is absent from the supplied whitelist.\nValue: A switch with no additional value.\nIf omitted: Filtering uses whitelist membership when a whitelist is present.\nConditions: With a whitelist, a QC CSV normally ends with a non-whitelist aggregate row. Enabling this switch suppresses that aggregate row.\nExample: Enable --output-mappings-not-in-whitelist.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-mappings-not-in-whitelist"
          }
        },
        {
          "id": "chr_order",
          "label": "Alignment chromosome order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--chr-order",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set chromosome order for sorting alignments.\nValue: One exact reference sequence name per line, in order.\nIf omitted: Use reference sequence order.\nConditions: List all reference names relevant to this job once.\nExample: order.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chr-order"
          }
        },
        {
          "id": "bed",
          "label": "Write fragment intervals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--BED"
          },
          "doc": "Purpose: Select the native BED-style single-read or fragment representation.\nValue: A switch with no additional value.\nIf omitted: BED is the generic, atac and chip default; hic chooses pairs.\nConditions: The format is chosen by flags, independent of the output filename. Use one explicit format.\nExample: Enable --BED.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BED"
          }
        },
        {
          "id": "tagalign",
          "label": "Write TagAlign intervals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--TagAlign"
          },
          "doc": "Purpose: Write individual aligned ends. With bulk paired reads, the first row of each pair has six columns and the second has seven, ending in the duplicate count. Bulk single-end reads have seven columns, ending in the duplicate count. With barcode input each interval has six columns for either layout.\nValue: A switch with no additional value.\nIf omitted: BED is the generic default.\nConditions: Use a destination such as ends.tagAlign. Format flag spelling is case-sensitive.\nExample: Enable --TagAlign.",
          "taffish:cli": {
            "origin": "local",
            "long": "--TagAlign"
          }
        },
        {
          "id": "sam",
          "label": "Write SAM alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--SAM"
          },
          "doc": "Purpose: Emit a SAM header and alignment records for downstream consumers.\nValue: A switch with no additional value.\nIf omitted: Use the preset format or generic BED.\nConditions: SAM overrides the other native output-format switches when combined. Use a .sam filename for automatic collection.\nExample: Enable --SAM.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SAM"
          }
        },
        {
          "id": "pairs",
          "label": "Write Hi-C contact pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--pairs"
          },
          "doc": "Purpose: Emit a 4DN-style pairs file with header and paired contact records.\nValue: A switch with no additional value.\nIf omitted: Only hic enables this format automatically.\nConditions: Requires read 2 when pairs is the effective output. --SAM overrides explicit --pairs.\nExample: Enable --pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs"
          }
        },
        {
          "id": "flip_order",
          "label": "Chromosome order for flipping pairs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "--pairs-natural-chr-order",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose chromosome order for deciding which member of each contact pair comes first.\nValue: One exact reference sequence name per line in the desired order.\nIf omitted: Use the custom chromosome order if given, otherwise the reference order.\nConditions: Applies to the orientation of pairs. General alignment order uses --chr-order.\nExample: order.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs-natural-chr-order"
          }
        },
        {
          "id": "translate",
          "label": "Barcode translation table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 44,
            "prefix": "--barcode-translate",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Convert cell barcodes into output identifiers in the fragment file.\nValue: Two tab- or comma-separated columns: target ID first, source barcode sequence second. Keep segment sizes consistent.\nIf omitted: The native input barcode is written.\nConditions: Supply barcode reads and a matching entry for each barcode segment to translate. QC CSV rows retain source barcode keys.\nExample: translate.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-translate"
          }
        },
        {
          "id": "summary",
          "label": "Mapping QC destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 45,
            "prefix": "--summary",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write per-dataset or per-barcode count and quality estimates alongside the alignment file.\nValue: A new writable CSV path, separate from the alignment destination.\nIf omitted: No QC CSV is requested.\nConditions: Compare total, duplicate, unmapped, lowmapq, cachehit and fric with the raw read set. A bulk row has an empty barcode. A whitelist can add a non-whitelist aggregate.\nExample: qc.csv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--summary"
          }
        },
        {
          "id": "match",
          "label": "Alignment match score",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-A"
          },
          "doc": "Purpose: Set the score associated with a matching base in the aligner configuration.\nValue: An integer score.\nIf omitted: Use 1.\nConditions: This is a registered development option hidden from the normal help.\nExample: 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-A",
            "long": "--match-score"
          }
        },
        {
          "id": "mismatch",
          "label": "Alignment mismatch penalty",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-B"
          },
          "doc": "Purpose: Set the penalty associated with a mismatching base.\nValue: An integer cost.\nIf omitted: Use 4.\nConditions: This is a registered development option hidden from the normal help.\nExample: 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B",
            "long": "--mismatch-penalty"
          }
        },
        {
          "id": "gap_open",
          "label": "Gap opening costs",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "-O",
            "itemSeparator": ","
          },
          "doc": "Purpose: Set the aligner's two gap opening costs.\nValue: Two integer costs, supplied as one comma-separated argument.\nIf omitted: Use 6 and 6.\nConditions: This is a registered development option hidden from the normal help.\nExample: [6, 6].",
          "taffish:cli": {
            "origin": "local",
            "short": "-O",
            "long": "--gap-open-penalties"
          }
        },
        {
          "id": "gap_extend",
          "label": "Gap extension costs",
          "type": [
            "null",
            {
              "type": "array",
              "items": "int"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "-E",
            "itemSeparator": ","
          },
          "doc": "Purpose: Set the two costs for extending alignment gaps.\nValue: Two integer costs, supplied as one comma-separated argument.\nIf omitted: Use 1 and 1.\nConditions: This is a registered development option hidden from the normal help.\nExample: [1, 1].",
          "taffish:cli": {
            "origin": "local",
            "short": "-E",
            "long": "--gap-extension-penalties"
          }
        },
        {
          "id": "best",
          "label": "Best mapping limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-n"
          },
          "doc": "Purpose: Cap the number of best mappings reported for a read.\nValue: A positive integer count.\nIf omitted: Use one.\nConditions: This is a registered development option hidden from the normal help. If this exceeds the repetitive-read limit, Chromap lowers it with a warning.\nExample: 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n",
            "long": "--max-num-best-mappings"
          }
        },
        {
          "id": "alloc_dist",
          "label": "Multimapper allocation distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--multi-mapping-allocation-distance"
          },
          "doc": "Purpose: Set the neighborhood from which unique mappings inform multimapper allocation.\nValue: An integer distance in bases from a mapping end.\nIf omitted: Use zero.\nConditions: This is a registered development option hidden from the normal help. Use with allocation enabled.\nExample: 100.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multi-mapping-allocation-distance"
          }
        },
        {
          "id": "alloc_seed",
          "label": "Allocation random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--multi-mapping-allocation-seed"
          },
          "doc": "Purpose: Fix the random seed for allocation of multi-mapping reads.\nValue: An integer seed.\nIf omitted: Use 11.\nConditions: This is a registered development option hidden from the normal help. Use with allocation enabled.\nExample: 11.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multi-mapping-allocation-seed"
          }
        },
        {
          "id": "drop",
          "label": "Repetitive read cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--drop-repetitive-reads"
          },
          "doc": "Purpose: Discard reads with too many equally good mappings.\nValue: An integer maximum count of best mappings per read.\nIf omitted: Use 500000.\nConditions: This is a registered development option hidden from the normal help.\nExample: 500000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--drop-repetitive-reads"
          }
        },
        {
          "id": "allocate",
          "label": "Allocate multi-mapping reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--allocate-multi-mappings"
          },
          "doc": "Purpose: Enable allocation of reads mapping to more than one position.\nValue: A switch with no additional value.\nIf omitted: Unique-only output is enabled by default.\nConditions: This is a registered development option hidden from the normal help. Use data containing ambiguous mappings. The fixed implementation asserts when its allocation list is empty; nearby uniquely mapped reads determine assignment weights.\nExample: Enable --allocate-multi-mappings.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allocate-multi-mappings"
          }
        },
        {
          "id": "paf",
          "label": "Write development PAF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--PAF"
          },
          "doc": "Purpose: Choose the native test writer for pairwise alignment format.\nValue: A switch with no additional value.\nIf omitted: The public formats are preferred for routine work.\nConditions: This is a registered development option hidden from the normal help. Pairs and SAM switches have higher priority.\nExample: Enable --PAF.",
          "taffish:cli": {
            "origin": "local",
            "long": "--PAF"
          }
        },
        {
          "id": "skip_bc",
          "label": "Skip the weak whitelist-match check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--skip-barcode-check"
          },
          "doc": "Purpose: Suppress the low-overlap safeguard when comparing sampled barcode reads to the whitelist.\nValue: A switch with no additional value.\nIf omitted: The safeguard is active.\nConditions: This is a registered development option hidden from the normal help. Sequence length and input validity still matter.\nExample: Enable --skip-barcode-check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-barcode-check"
          }
        },
        {
          "id": "cache_size",
          "label": "Alignment cache capacity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--cache-size"
          },
          "doc": "Purpose: Choose the number of slots in the mapping cache.\nValue: An integer from 2000000 through 15000000 inclusive.\nIf omitted: Use 4000003.\nConditions: This is a registered development option hidden from the normal help.\nExample: 2000000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cache-size"
          }
        },
        {
          "id": "cache_update",
          "label": "Cache update sampling parameter",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 58,
            "prefix": "--cache-update-param"
          },
          "doc": "Purpose: Set the sampling parameter controlling updates to the mapping cache.\nValue: A numeric value from 0 through 1. The source accepts zero.\nIf omitted: Use 0.01.\nConditions: This is a registered development option hidden from the normal help. The published binary accepted zero in a paired mapping run.\nExample: 0.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cache-update-param"
          }
        },
        {
          "id": "cache_debug",
          "label": "Dump the mapping cache to stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 59,
            "prefix": "--debug-cache"
          },
          "doc": "Purpose: Write debug messages and a detailed slot dump to stdout during paired mapping.\nValue: A switch with no additional value.\nIf omitted: The native cache dump is off.\nConditions: This is a registered development option hidden from the normal help. Reserve substantial space for captured stdout. Even the ten-pair fixture with the minimum cache produced over 400 MB.\nExample: Enable --debug-cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug-cache"
          }
        },
        {
          "id": "minhash",
          "label": "MinHash sketch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--k-for-minhash"
          },
          "doc": "Purpose: Set the number of values stored per sketch for cache-slot estimation.\nValue: An integer from 1 through 1999 inclusive.\nIf omitted: Use 250.\nConditions: This is a registered development option hidden from the normal help.\nExample: 250.",
          "taffish:cli": {
            "origin": "local",
            "long": "--k-for-minhash"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Ordinary mapping, help and version leave stdout empty. The development switch --debug-cache writes potentially large cache diagnostics to stdout during paired mapping. The alignment file remains at -o.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "indexes",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected binary indexes",
          "doc": "Binary results in the working directory or one immediate subdirectory. Other names need separate retrieval.",
          "outputBinding": {
            "glob": [
              "*.index",
              "*/*.index"
            ]
          }
        },
        {
          "id": "alignments_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected mappings",
          "doc": "Native format is set by flags. Only these example suffixes are collected at the working directory or one level down.",
          "outputBinding": {
            "glob": [
              "*.bed",
              "*/*.bed",
              "*.bedpe",
              "*/*.bedpe",
              "*.tagAlign",
              "*/*.tagAlign",
              "*.sam",
              "*/*.sam",
              "*.pairs",
              "*/*.pairs",
              "*.paf",
              "*/*.paf"
            ]
          }
        },
        {
          "id": "qc_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected QC CSV files",
          "doc": "Read the requested summary file. This filename-based collector may also match pre-existing output files in a reused job directory.",
          "outputBinding": {
            "glob": [
              "*.csv",
              "*/*.csv"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "The documented runs use named files. A bare dash is not a documented stdin contract for this form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Ordinary mapping, help and version leave stdout empty. The development switch --debug-cache writes potentially large cache diagnostics to stdout during paired mapping. The alignment file remains at -o."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read native help and 0.3.2-r518 here. Mapping also prints parameter choices, reference/index loading, counts and failures here. Native validation errors tested in the fixed image returned 255."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
        ],
        "basis": "All public parser options and the fifteen registered development options are represented. Read lanes can be supplied through staged File fields or native text expressions over a mounted directory. Shell utilities in the image and unregistered peak/matrix options are outside this executable."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr"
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
                "input": "build"
              },
              {
                "input": "ref"
              },
              {
                "input": "out"
              },
              {
                "input": "min_frag"
              },
              {
                "input": "kmer"
              },
              {
                "input": "window"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "r2"
              },
              {
                "input": "barcode"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "frip_params"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              },
              {
                "input": "match"
              },
              {
                "input": "mismatch"
              },
              {
                "input": "gap_open"
              },
              {
                "input": "gap_extend"
              },
              {
                "input": "best"
              },
              {
                "input": "alloc_dist"
              },
              {
                "input": "alloc_seed"
              },
              {
                "input": "drop"
              },
              {
                "input": "allocate"
              },
              {
                "input": "paf"
              },
              {
                "input": "skip_bc"
              },
              {
                "input": "cache_size"
              },
              {
                "input": "cache_update"
              },
              {
                "input": "cache_debug"
              },
              {
                "input": "minhash"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "index-files",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ref"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "out"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Building an index needs both an input reference and a nonempty output path.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "build"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "build"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "map-files",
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
                        "input": "ref"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "out"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "index"
                  }
                }
              ]
            },
            "doc": "Mapping requires the original FASTA, a Chromap index and a nonempty output path.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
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
                          "input": "build"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "build"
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
                        "input": "r1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "r1_lanes"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "r1_lanes"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "whitelist-barcodes",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "barcode"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bc_lanes"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "bc_lanes"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Select barcode reads before asking for whitelist correction.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "whitelist"
                  }
                }
              ]
            }
          },
          {
            "key": "pairs-need-mates",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "r2"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "r2_lanes"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "r2_lanes"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "The effective pairs writer requires paired-end data.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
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
                              "input": "sam"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "sam"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "pairs"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "pairs"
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
                                    "input": "preset"
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "preset"
                                  },
                                  "value": "hic"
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
                                      "input": "paf"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "paf"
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
                                      "input": "tagalign"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "tagalign"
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
                                      "input": "bed"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "bed"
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
                  ]
                }
              ]
            }
          },
          {
            "key": "native-only-frip",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "frip_params"
                }
              }
            },
            "doc": "Consumer limitation: custom FRiP coefficients require semicolons in one native argument. Leave this field unset for generated jobs; see the parameter's native example.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "two-gap_open",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "gap_open"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Supply the documented two integer values together in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "gap_open"
                  }
                }
              ]
            }
          },
          {
            "key": "two-gap_extend",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "gap_extend"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Supply the documented two integer values together in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "gap_extend"
                  }
                }
              ]
            }
          },
          {
            "key": "two-freq",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "freq"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Supply the documented two integer values together in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "freq"
                  }
                }
              ]
            }
          },
          {
            "key": "range-mapq",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "mapq"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "mapq"
                  },
                  "value": 60
                }
              ]
            },
            "doc": "An integer from 0 to 60. Zero includes mappings below the usual threshold.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mapq"
                  }
                }
              ]
            }
          },
          {
            "key": "range-bc_errors",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "bc_errors"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "bc_errors"
                  },
                  "value": 2
                }
              ]
            },
            "doc": "An integer number of barcode mismatches, up to two in the upstream manual.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bc_errors"
                  }
                }
              ]
            }
          },
          {
            "key": "range-bc_prob",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "bc_prob"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "bc_prob"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "A probability between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "bc_prob"
                  }
                }
              ]
            }
          },
          {
            "key": "range-threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "A positive integer number of threads.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "range-cache_size",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cache_size"
                  },
                  "value": 2000000
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cache_size"
                  },
                  "value": 15000000
                }
              ]
            },
            "doc": "An integer from 2000000 through 15000000 inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cache_size"
                  }
                }
              ]
            }
          },
          {
            "key": "range-cache_update",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "cache_update"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "cache_update"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "A numeric value from 0 through 1. The source accepts zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cache_update"
                  }
                }
              ]
            }
          },
          {
            "key": "range-minhash",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "minhash"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "minhash"
                  },
                  "value": 1999
                }
              ]
            },
            "doc": "An integer from 1 through 1999 inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "minhash"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-kmer",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "kmer"
              },
              "value": 0
            },
            "doc": "Index dimensions must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                            "input": "build"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "build"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "kmer"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-window",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "window"
              },
              "value": 0
            },
            "doc": "Index dimensions must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                            "input": "build"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "build"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "window"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "menu",
            "label": "Read the native command menu",
            "doc": "Run with no data. The program prints its public argument groups on stderr. This is also the result of taf-chromap with no arguments.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1"
              },
              {
                "input": "r1_lanes"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run with no data. The program prints its public argument groups on stderr. This is also the result of taf-chromap with no arguments.",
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
                "key": "select-menu",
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "r1"
                            }
                          },
                          {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "r1_lanes"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "r1_lanes"
                                },
                                "value": ""
                              }
                            ]
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "help",
            "label": "Read the upstream options",
            "doc": "Ask for native help without data and read stderr.",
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
                "doc": "Ask for native help without data and read stderr.",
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
                      "op": "defined",
                      "ref": {
                        "input": "help"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the native build revision",
            "doc": "Ask for the Chromap build revision on stderr, with no data.",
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
                "doc": "Ask for the Chromap build revision on stderr, with no data.",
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
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                            "input": "version"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "index",
            "label": "Build a reusable reference index",
            "doc": "Supply a FASTA and a new writable binary destination; no read files are used. Keep the FASTA together with the resulting index.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "build"
              },
              {
                "input": "ref"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "min_frag"
              },
              {
                "input": "kmer"
              },
              {
                "input": "window"
              }
            ],
            "common": [
              {
                "input": "build"
              },
              {
                "input": "ref"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a FASTA and a new writable binary destination; no read files are used. Keep the FASTA together with the resulting index.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "build"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ref.index"
                  }
                ]
              },
              {
                "key": "fragment-length",
                "doc": "Select k=23 and window=11 from an expected shortest fragment of 81 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "build"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ref.index"
                  },
                  {
                    "ref": {
                      "input": "min_frag"
                    },
                    "value": 81
                  }
                ]
              },
              {
                "key": "explicit",
                "doc": "Set k=19 and window=10 explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "build"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ref.index"
                  },
                  {
                    "ref": {
                      "input": "kmer"
                    },
                    "value": 19
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-index",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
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
                                      "input": "version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "version"
                                    },
                                    "value": true
                                  }
                                ]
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
                                "input": "build"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "build"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ref"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "out"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "out"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "binary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "single",
            "label": "Map single-end reads",
            "doc": "Supply the reference, its index, a single-end file and an output filename. Without mate input the default result is one interval per reported read.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "threads"
              },
              {
                "input": "barcode"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the reference, its index, a single-end file and an output filename. Without mate input the default result is one interval per reported read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  }
                ]
              },
              {
                "key": "filter",
                "doc": "Control the error, seed and read-length filters; retain low-MAPQ records in this example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "errors"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "seeds"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "freq"
                    },
                    "value": [
                      500,
                      1000
                    ]
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_read"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
                      "op": "all",
                      "args": [
                        {
                          "op": "all",
                          "args": [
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
                                          "input": "help"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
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
                                          "input": "version"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "version"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                      "input": "build"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "build"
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
                                    "input": "r1"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r1_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r1_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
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
                                  "input": "r2"
                                }
                              },
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "r2_lanes"
                                    }
                                  },
                                  {
                                    "op": "ne",
                                    "ref": {
                                      "input": "r2_lanes"
                                    },
                                    "value": ""
                                  }
                                ]
                              }
                            ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "paired",
            "label": "Map paired-end reads",
            "doc": "Provide matched R1 and R2 files plus their reference/index and a writable destination. The default writer emits one bulk fragment row per reported pair.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "insert"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "bed"
              },
              {
                "input": "barcode"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide matched R1 and R2 files plus their reference/index and a writable destination. The default writer emits one bulk fragment row per reported pair.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  }
                ]
              },
              {
                "key": "spans",
                "doc": "Apply a fragment span limit, trim adapters and deduplicate before writing BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "insert"
                    },
                    "value": 2000
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dedup"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bulk_dedup"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bed"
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
                          "op": "all",
                          "args": [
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
                                          "input": "help"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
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
                                          "input": "version"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "version"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                      "input": "build"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "build"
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
                                    "input": "r1"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r1_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r1_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r2"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r2_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "lanes",
            "label": "Map multiple ordered lanes",
            "doc": "Expose the example lane files inside the container at /data. Provide the comma-separated paths as single values. Match lane order and read record order. Only reference and index are staged through File fields in this example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "out"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "sam"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "r2"
              },
              {
                "input": "barcode"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "out"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Expose the example lane files inside the container at /data. Provide the comma-separated paths as single values. Match lane order and read record order. Only reference and index are staged through File fields in this example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "lanes.sam"
                  },
                  {
                    "ref": {
                      "input": "r1_lanes"
                    },
                    "value": "/data/read1.fq,/data/read1-b.fq"
                  },
                  {
                    "ref": {
                      "input": "r2_lanes"
                    },
                    "value": "/data/read2.fq,/data/read2-b.fq"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-lanes",
                "doc": "Map both R1 lanes as single-end reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "lanes.sam"
                  },
                  {
                    "ref": {
                      "input": "r1_lanes"
                    },
                    "value": "/data/read1.fq,/data/read1-b.fq"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "barcoded-lanes",
                "doc": "Associate each pair with the corresponding barcode lane and use an independent fragment destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "lanes.bed"
                  },
                  {
                    "ref": {
                      "input": "r1_lanes"
                    },
                    "value": "/data/read1.fq,/data/read1-b.fq"
                  },
                  {
                    "ref": {
                      "input": "r2_lanes"
                    },
                    "value": "/data/read2.fq,/data/read2-b.fq"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": false
                  },
                  {
                    "ref": {
                      "input": "bc_lanes"
                    },
                    "value": "/data/barcode.fq,/data/barcode-b.fq"
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  }
                ]
              },
              {
                "key": "append",
                "doc": "Stage the first read pair as File inputs, then append a second lane from the mounted data path. Each input role is passed twice, keeping both lanes in order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "combined.sam"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1_lanes"
                    },
                    "value": "/data/read1-b.fq"
                  },
                  {
                    "ref": {
                      "input": "r2_lanes"
                    },
                    "value": "/data/read2-b.fq"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-lanes",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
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
                                      "input": "version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "version"
                                    },
                                    "value": true
                                  }
                                ]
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
                                  "input": "build"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "build"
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
                                "input": "r1"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r1_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r1_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "r1_lanes"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "r1_lanes"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "atac",
            "label": "Map bulk ATAC-seq fragments",
            "doc": "Map a paired bulk ATAC dataset with adapter trimming, Tn5 shift, deduplication and disk-backed storage.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "barcode"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Map a paired bulk ATAC dataset with adapter trimming, Tn5 shift, deduplication and disk-backed storage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "atac.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  }
                ]
              },
              {
                "key": "explicit-shift",
                "doc": "Request the coordinate shift and low-memory processing explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "atac.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "shift"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "low_mem"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-atac",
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
                              "op": "all",
                              "args": [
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
                                              "input": "help"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "help"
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
                                              "input": "version"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "version"
                                            },
                                            "value": true
                                          }
                                        ]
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
                                          "input": "build"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "build"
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
                                        "input": "r1"
                                      }
                                    },
                                    {
                                      "op": "all",
                                      "args": [
                                        {
                                          "op": "defined",
                                          "ref": {
                                            "input": "r1_lanes"
                                          }
                                        },
                                        {
                                          "op": "ne",
                                          "ref": {
                                            "input": "r1_lanes"
                                          },
                                          "value": ""
                                        }
                                      ]
                                    }
                                  ]
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r2_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r2_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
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
                                    "input": "ref"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "out"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "out"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "index"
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
                                "input": "preset"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "preset"
                              },
                              "value": "atac"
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
                              "input": "barcode"
                            }
                          },
                          {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "bc_lanes"
                                }
                              },
                              {
                                "op": "ne",
                                "ref": {
                                  "input": "bc_lanes"
                                },
                                "value": ""
                              }
                            ]
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "scratch",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "chip",
            "label": "Map ChIP-seq fragments",
            "doc": "Map paired ChIP reads and remove duplicates. Default fragment output is written in BED-style format.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "barcode"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Map paired ChIP reads and remove duplicates. Default fragment output is written in BED-style format.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "chip.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "chip"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chip",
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
                                          "input": "help"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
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
                                          "input": "version"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "version"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                      "input": "build"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "build"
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
                                    "input": "r1"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r1_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r1_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r2"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r2_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "preset"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "preset"
                          },
                          "value": "chip"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "scratch",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "hic",
            "label": "Map Hi-C contacts",
            "doc": "Map Hi-C contacts using split alignment. The default pairs writer records chromosome pairs in a headered text file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "paf"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "bed"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "split"
              },
              {
                "input": "barcode"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Map Hi-C contacts using split alignment. The default pairs writer records chromosome pairs in a headered text file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "hic.pairs"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "hic"
                  }
                ]
              },
              {
                "key": "ordered",
                "doc": "Choose a reference order for sorting and flipping pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "hic.pairs"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "hic"
                  },
                  {
                    "ref": {
                      "input": "chr_order"
                    },
                    "value": {
                      "class": "File",
                      "location": "order.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "flip_order"
                    },
                    "value": {
                      "class": "File",
                      "location": "order.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hic",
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
                              "op": "all",
                              "args": [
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
                                              "input": "help"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "help"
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
                                              "input": "version"
                                            }
                                          },
                                          {
                                            "op": "eq",
                                            "ref": {
                                              "input": "version"
                                            },
                                            "value": true
                                          }
                                        ]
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
                                          "input": "build"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "build"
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
                                        "input": "r1"
                                      }
                                    },
                                    {
                                      "op": "all",
                                      "args": [
                                        {
                                          "op": "defined",
                                          "ref": {
                                            "input": "r1_lanes"
                                          }
                                        },
                                        {
                                          "op": "ne",
                                          "ref": {
                                            "input": "r1_lanes"
                                          },
                                          "value": ""
                                        }
                                      ]
                                    }
                                  ]
                                }
                              ]
                            },
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r2_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r2_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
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
                                    "input": "ref"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "out"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "out"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "index"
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
                                "input": "preset"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "preset"
                              },
                              "value": "hic"
                            }
                          ]
                        }
                      ]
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
                                  "input": "sam"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "sam"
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
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "pairs"
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "pairs"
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
                                        "input": "preset"
                                      }
                                    },
                                    {
                                      "op": "eq",
                                      "ref": {
                                        "input": "preset"
                                      },
                                      "value": "hic"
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
                                          "input": "paf"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "paf"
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
                                          "input": "tagalign"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "tagalign"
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
                                          "input": "bed"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "bed"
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
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "scratch",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "cells",
            "label": "Map single-cell ATAC fragments",
            "doc": "Supply barcode records in step with the genomic pairs. With a whitelist, matching and correction use its barcode sequences. The fragment file has the cell barcode in column four.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "barcode"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "layout"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "barcode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply barcode records in step with the genomic pairs. With a whitelist, matching and correction use its barcode sequences. The fragment file has the cell barcode in column four.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  }
                ]
              },
              {
                "key": "correct",
                "doc": "Supply whitelist and read layout; choose barcode correction threshold and probability.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "bc_errors"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "bc_prob"
                    },
                    "value": 0.95
                  },
                  {
                    "ref": {
                      "input": "layout"
                    },
                    "value": "bc:0:15,r1:0:-1,r2:0:-1"
                  },
                  {
                    "ref": {
                      "input": "cell_dedup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "translate",
                "doc": "Write translated fragment IDs using a target/source table. With unlisted mappings allowed, the QC CSV lists source barcodes and omits the non-whitelist aggregate row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": {
                      "class": "File",
                      "location": "translate.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "qc.csv"
                  },
                  {
                    "ref": {
                      "input": "allow_unlisted"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "filtered-summary",
                "doc": "Retain whitelist filtering and read the non-whitelist aggregate even when its count is zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": {
                      "class": "File",
                      "location": "translate.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "qc.csv"
                  }
                ]
              },
              {
                "key": "embedded",
                "doc": "Use the first sixteen bases of read 1 as the barcode and the remaining bases as genomic read 1. The same file is given for both roles.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "layout"
                    },
                    "value": "bc:0:15,r1:16:-1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cells",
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
                                          "input": "help"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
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
                                          "input": "version"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "version"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                      "input": "build"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "build"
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
                                    "input": "r1"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r1_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r1_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r2"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r2_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "barcode"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "bc_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "bc_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "preset"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "preset"
                          },
                          "value": "atac"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "scratch",
              "qc"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "sam",
            "label": "Write sequence alignments as SAM",
            "doc": "Choose a writable SAM file. Read the @SQ headers and alignment rows in that file. Both single-end and paired-end inputs work.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "sam"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "barcode"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a writable SAM file. Read the @SQ headers and alignment rows in that file. Both single-end and paired-end inputs work.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "align.sam"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "Read gzip-compressed mate files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "align.sam"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single",
                "doc": "Write SAM from single-end reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "single.sam"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sam",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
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
                                      "input": "version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "version"
                                    },
                                    "value": true
                                  }
                                ]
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
                                  "input": "build"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "build"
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
                                "input": "r1"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r1_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r1_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "sam"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sam"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "tagalign",
            "label": "Write one interval per aligned read end",
            "doc": "Read the named TagAlign file. This version writes alternating six- and seven-column lines for bulk paired ends, adding the duplicate count to each second line. Bulk single-end records each have seven columns. With barcode input each single-end or paired-end interval has six columns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "paf"
              },
              {
                "input": "barcode"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "preset"
              },
              {
                "input": "tagalign"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the named TagAlign file. This version writes alternating six- and seven-column lines for bulk paired ends, adding the duplicate count to each second line. Bulk single-end records each have seven columns. With barcode input each single-end or paired-end interval has six columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "ends.tagAlign"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "chip"
                  },
                  {
                    "ref": {
                      "input": "tagalign"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single",
                "doc": "Write seven-column intervals, including the duplicate count, from bulk single-end reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "single.tagAlign"
                  },
                  {
                    "ref": {
                      "input": "tagalign"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "barcoded",
                "doc": "Write six-column mate intervals when barcode input is present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "barcoded.tagAlign"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "atac"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "tagalign"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-barcoded",
                "doc": "Write one six-column interval for each passing barcoded single-end read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "single-barcoded.tagAlign"
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "tagalign"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tagalign",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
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
                                      "input": "version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "version"
                                    },
                                    "value": true
                                  }
                                ]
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
                                  "input": "build"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "build"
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
                                "input": "r1"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r1_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r1_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "tagalign"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "tagalign"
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
                              "input": "sam"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "sam"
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
                              "input": "pairs"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "pairs"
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
                              "input": "paf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "paf"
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
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "qc",
            "label": "Write mapping counts and quality estimates",
            "doc": "Choose distinct mapping and CSV paths. Read the CSV with the matching raw read counts. fric divides cache hits by mapped count; estfrip is an estimate. The paired writer can omit numcacheslots. Single-end output retains this column.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "summary"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "barcode"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "mapq"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose distinct mapping and CSV paths. Read the CSV with the matching raw read counts. fric divides cache hits by mapped count; estfrip is an estimate. The paired writer can omit numcacheslots. Single-end output retains this column.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "qc.csv"
                  }
                ]
              },
              {
                "key": "cache-column",
                "doc": "Suppress the optional final column on paired reads while retaining the native model coefficients.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "qc.csv"
                  },
                  {
                    "ref": {
                      "input": "no_slots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single",
                "doc": "Read the single-end summary including numcacheslots.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bed"
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "qc.csv"
                  },
                  {
                    "ref": {
                      "input": "no_slots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-qc",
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
                              "op": "not",
                              "arg": {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "help"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "help"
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
                                      "input": "version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "version"
                                    },
                                    "value": true
                                  }
                                ]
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
                                  "input": "build"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "build"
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
                                "input": "r1"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r1_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r1_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "summary"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "summary"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "development",
            "label": "Inspect the development mapping modes",
            "doc": "Use a separate output when evaluating registered development switches. PAF and cache settings were exercised on simulated reads. A successful example does not establish the analytical effect of an experimental setting.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "paf"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "build"
              },
              {
                "input": "r1_lanes"
              },
              {
                "input": "r2_lanes"
              },
              {
                "input": "sam"
              },
              {
                "input": "pairs"
              },
              {
                "input": "match"
              },
              {
                "input": "mismatch"
              },
              {
                "input": "gap_open"
              },
              {
                "input": "gap_extend"
              },
              {
                "input": "best"
              },
              {
                "input": "alloc_dist"
              },
              {
                "input": "mapq"
              },
              {
                "input": "alloc_seed"
              },
              {
                "input": "drop"
              },
              {
                "input": "allocate"
              },
              {
                "input": "cache_size"
              },
              {
                "input": "cache_update"
              },
              {
                "input": "cache_debug"
              },
              {
                "input": "minhash"
              },
              {
                "input": "skip_bc"
              },
              {
                "input": "barcode"
              },
              {
                "input": "whitelist"
              },
              {
                "input": "bc_lanes"
              },
              {
                "input": "preset"
              },
              {
                "input": "split"
              },
              {
                "input": "errors"
              },
              {
                "input": "seeds"
              },
              {
                "input": "freq"
              },
              {
                "input": "insert"
              },
              {
                "input": "min_read"
              },
              {
                "input": "trim"
              },
              {
                "input": "dedup"
              },
              {
                "input": "bulk_dedup"
              },
              {
                "input": "cell_dedup"
              },
              {
                "input": "shift"
              },
              {
                "input": "low_mem"
              },
              {
                "input": "bc_errors"
              },
              {
                "input": "bc_prob"
              },
              {
                "input": "threads"
              },
              {
                "input": "no_slots"
              },
              {
                "input": "layout"
              },
              {
                "input": "allow_unlisted"
              },
              {
                "input": "chr_order"
              },
              {
                "input": "bed"
              },
              {
                "input": "tagalign"
              },
              {
                "input": "flip_order"
              },
              {
                "input": "translate"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "ref"
              },
              {
                "input": "index"
              },
              {
                "input": "r1"
              },
              {
                "input": "out"
              },
              {
                "input": "r2"
              },
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a separate output when evaluating registered development switches. PAF and cache settings were exercised on simulated reads. A successful example does not establish the analytical effect of an experimental setting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "dev.paf"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "scoring",
                "doc": "Set the two scoring penalties explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "dev.paf"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "match"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "mismatch"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "gap_open"
                    },
                    "value": [
                      6,
                      6
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap_extend"
                    },
                    "value": [
                      1,
                      1
                    ]
                  }
                ]
              },
              {
                "key": "allocation",
                "doc": "Use repeat-ref.fa and its own index. This simulated reference duplicates one interval. The matching reads contain both unique and ambiguous mappings. Two reported candidates and a neighborhood with unique reads allow the native allocator to complete.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeat-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "repeat.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "dev.paf"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "best"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "alloc_dist"
                    },
                    "value": 30000
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "alloc_seed"
                    },
                    "value": 11
                  },
                  {
                    "ref": {
                      "input": "drop"
                    },
                    "value": 500000
                  },
                  {
                    "ref": {
                      "input": "allocate"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cache",
                "doc": "Inspect the cache lower boundary and a one-value sketch. With verbose dumping enabled, the ten-pair fixture produced 432,000,080 bytes on stdout in addition to its PAF file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "dev.paf"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cache_size"
                    },
                    "value": 2000000
                  },
                  {
                    "ref": {
                      "input": "cache_update"
                    },
                    "value": 0.0
                  },
                  {
                    "ref": {
                      "input": "cache_debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "minhash"
                    },
                    "value": 250
                  }
                ]
              },
              {
                "key": "barcode-check",
                "doc": "Skip the low whitelist-overlap diagnostic for this controlled barcoded input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.index"
                    }
                  },
                  {
                    "ref": {
                      "input": "r1"
                    },
                    "value": {
                      "class": "File",
                      "location": "read1.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "dev.paf"
                  },
                  {
                    "ref": {
                      "input": "r2"
                    },
                    "value": {
                      "class": "File",
                      "location": "read2.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_bc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "barcode"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "whitelist"
                    },
                    "value": {
                      "class": "File",
                      "location": "whitelist.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-development",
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
                                          "input": "help"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "help"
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
                                          "input": "version"
                                        }
                                      },
                                      {
                                        "op": "eq",
                                        "ref": {
                                          "input": "version"
                                        },
                                        "value": true
                                      }
                                    ]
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
                                      "input": "build"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "build"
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
                                    "input": "r1"
                                  }
                                },
                                {
                                  "op": "all",
                                  "args": [
                                    {
                                      "op": "defined",
                                      "ref": {
                                        "input": "r1_lanes"
                                      }
                                    },
                                    {
                                      "op": "ne",
                                      "ref": {
                                        "input": "r1_lanes"
                                      },
                                      "value": ""
                                    }
                                  ]
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r2"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "r2_lanes"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "r2_lanes"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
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
                                "input": "ref"
                              }
                            },
                            {
                              "op": "all",
                              "args": [
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "out"
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "out"
                                  },
                                  "value": ""
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "index"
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
                            "input": "paf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "paf"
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
                              "input": "sam"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "sam"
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
                              "input": "pairs"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "pairs"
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
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignments",
              "qc",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Ordinary mapping, help and version leave stdout empty. The development switch --debug-cache writes potentially large cache diagnostics to stdout during paired mapping. The alignment file remains at -o.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read native help and 0.3.2-r518 here. Mapping also prints parameter choices, reference/index loading, counts and failures here. Native validation errors tested in the fixed image returned 255.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ]
          },
          {
            "key": "binary",
            "label": "Reference index",
            "doc": "The path given with -o receives a binary index whose first two stored integers are the k-mer length and minimizer window. Retain the exact FASTA for later mapping.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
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
                        "input": "build"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "build"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "alignments",
            "label": "Primary mapping file",
            "doc": "The -o file contains fragment intervals, separate TagAlign ends, SAM, contact pairs or development PAF according to the active format. A valid file may contain no passing alignments. The filename suffix does not select a writer.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
                              "input": "help"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "help"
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
                              "input": "version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        ]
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
                          "input": "build"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "build"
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
                        "input": "r1"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "r1_lanes"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "r1_lanes"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "qc",
            "label": "Mapping counts and estimates",
            "doc": "The --summary CSV holds total, duplicate, unmapped, lowmapq, cachehit, fric and estfrip, plus numcacheslots when emitted. Bulk uses an empty barcode. A whitelist adds the non-whitelist aggregate row only while unlisted mappings are filtered. fric is cachehit divided by mapped count, or zero if there are no mapped reads. estfrip is a model estimate and reaches zero when fric is zero. Compare with the actual reads and alignments; Chromap does not compute overlaps against called peaks.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "summary"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "summary"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "pathFrom": {
              "input": "summary"
            }
          },
          {
            "key": "scratch",
            "label": "Low-memory working files",
            "doc": "Low-memory processing may write intermediate mapping files and merge them. Reserve space in the writable working directory. Successful temporary files are not deliverables.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/help/stderr",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap_driver.cc",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/chromap.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/upstream/src/summary_metadata.h",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/allocation-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                                  "input": "help"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "help"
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
                                  "input": "version"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "version"
                                },
                                "value": true
                              }
                            ]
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
                              "input": "build"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "build"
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
                            "input": "r1"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "r1_lanes"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "r1_lanes"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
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
                            "input": "low_mem"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "low_mem"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "preset"
                      }
                    }
                  ]
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Rules cover primary mode selection, input alternatives, paired contact output and bounded parameters. The files' visibility, contents, lane correspondence and the writable locations still need checking before a run. Use distinct names for outputs. The human example for --frip-est-params was verified at the native executable. The current Core word encoder rejects its mandatory semicolons. Leave it unset when generating jobs."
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
      "id": "#smoke",
      "class": "CommandLineTool",
      "label": "Check the packaged tiny fixtures",
      "doc": "Run the shell script shipped by the Chromap package. It copies its reference and simulated reads to a fresh temporary directory and exercises index, BED, QC CSV, SAM, Hi-C and compressed input. No user data are required.",
      "baseCommand": [
        "taf-chromap",
        "chromap-smoke.sh"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default self-test completes silently. The process exit reports success.",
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
          "doc": "The default self-test completes silently. The process exit reports success."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Diagnostics appear here if a command or assertion fails; the cleanup trap removes the temporary directory."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/docker/chromap-smoke.sh"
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
            "key": "smoke",
            "label": "Run the packaged self-test",
            "doc": "Use the bundled simulated files. Expect exit zero and no persistent outputs on success.",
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
                "doc": "Use the bundled simulated files. Expect exit zero and no persistent outputs on success.",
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
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/docker/chromap-smoke.sh",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/smoke/run.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default self-test completes silently. The process exit reports success.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/docker/chromap-smoke.sh",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/smoke/run.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Diagnostics appear here if a command or assertion fails; the cleanup trap removes the temporary directory.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/source/package/docker/chromap-smoke.sh",
              "../../../../../../logs/bio/tools/chromap/0.3.2-r1/rev-1/release-03/smoke/run.json"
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
    }
  ]
}
