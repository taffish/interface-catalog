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
  "taffish:entryBasis": "The tagged bustools dispatcher implements 21 subcommands under 25 tokens. Native text/dump, allowlist/whitelist/onlist and decompress/inflate are equivalent spellings. The short native menu lists 14 of the 21 implementations. The host package queries and native root menu are described separately. Source tag v0.45.1 and linux/arm64 release executable were checked.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bustools",
    "name": "bustools",
    "version": "0.45.1-r1",
    "command": "taf-bustools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a bustools task",
      "doc": "Read the package help and choose a native entry. Use taf-bustools bustools COMMAND so the image actually runs bustools. With this package and Core, bare taf-bustools sort selects the system sort, and bare taf-bustools version looks for an executable named version. A leading -- ends host-option parsing but does not turn a bare program name into a bustools subcommand. Choose text to inspect raw BUS fields, sort and correct to prepare records, count to create matrices, inspect for summary metrics, or the named conversion, grouping and extraction tasks below. The fixed host launcher also accepts -h for package help.",
      "baseCommand": [
        "taf-bustools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The release's packaged help text appears on stdout. The native short menu has a separate entry.",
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
          "doc": "The release's packaged help text appears on stdout. The native short menu has a separate entry."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-help/stdout.txt"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#native-menu",
            "#sort",
            "#merge",
            "#mash",
            "#cite",
            "#version",
            "#text",
            "#fromtext",
            "#correct",
            "#count",
            "#predict",
            "#umicorrect",
            "#capture",
            "#allowlist",
            "#project",
            "#inspect",
            "#linker",
            "#collapse",
            "#clusterhist",
            "#extract",
            "#compress",
            "#decompress"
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
            "label": "Choose a bustools task",
            "doc": "Read the package help and choose a native entry. Use taf-bustools bustools COMMAND so the image actually runs bustools. With this package and Core, bare taf-bustools sort selects the system sort, and bare taf-bustools version looks for an executable named version. A leading -- ends host-option parsing but does not turn a bare program name into a bustools subcommand. Choose text to inspect raw BUS fields, sort and correct to prepare records, count to create matrices, inspect for summary metrics, or the named conversion, grouping and extraction tasks below.",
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
                "doc": "Read the package help and choose a native entry. Use taf-bustools bustools COMMAND so the image actually runs bustools. With this package and Core, bare taf-bustools sort selects the system sort, and bare taf-bustools version looks for an executable named version. A leading -- ends host-option parsing but does not turn a bare program name into a bustools subcommand. Choose text to inspect raw BUS fields, sort and correct to prepare records, count to create matrices, inspect for summary metrics, or the named conversion, grouping and extraction tasks below.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-help/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The release's packaged help text appears on stdout. The native short menu has a separate entry.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-help/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-help/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json"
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
      "label": "Read the TAFFISH package version",
      "doc": "Read repository identity and full package version 0.45.1-r1. Native bustools version reports the upstream version separately. -v is a host alias.",
      "baseCommand": [
        "taf-bustools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package identity on stdout.",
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
          "doc": "Read the package identity on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-version/stdout.txt"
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
            "label": "Read the TAFFISH package version",
            "doc": "Read repository identity and full package version 0.45.1-r1. Native bustools version reports the upstream version separately. -v is a host alias.",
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
                "doc": "Read repository identity and full package version 0.45.1-r1. Native bustools version reports the upstream version separately. -v is a host alias.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-version/stdout.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the package identity on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-version/stdout.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/host-version/stdout.txt"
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
      "label": "Preview the generated package command",
      "doc": "Request the fixed host launcher's generated shell script for the default invocation. To preview a specific native action from a shell, append bustools and the subcommand after --compile. Reading the generated text does not execute the data operation.",
      "baseCommand": [
        "taf-bustools",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A shell script is printed on stdout.",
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
          "doc": "A shell script is printed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json"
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
            "label": "Preview the generated package command",
            "doc": "Request the fixed host launcher's generated shell script for the default invocation. To preview a specific native action from a shell, append bustools and the subcommand after --compile. Reading the generated text does not execute the data operation.",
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
                "doc": "Request the fixed host launcher's generated shell script for the default invocation. To preview a specific native action from a shell, append bustools and the subcommand after --compile. Reading the generated text does not execute the data operation.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A shell script is printed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/host-02/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/package/src/main.taf"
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
      "id": "#native-menu",
      "class": "CommandLineTool",
      "label": "Read the native command menu",
      "doc": "Invoke the fixed upstream binary without a subcommand. It prints its 14-item short menu and exits 1. The packaged root lists more available operations. Unknown commands can print the same menu and exit zero with an error on stderr. A CWL runner can report permanentFail for this valid menu query. Read the separately saved native stdout.",
      "baseCommand": [
        "taf-bustools",
        "bustools"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native short menu appears on stdout.",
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
          "doc": "The native short menu appears on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/root/stdout.txt"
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
            "label": "Read the native command menu",
            "doc": "Invoke the fixed upstream binary without a subcommand. It prints its 14-item short menu and exits 1. The packaged root lists more available operations. Unknown commands can print the same menu and exit zero with an error on stderr.",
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
                "doc": "Invoke the fixed upstream binary without a subcommand. It prints its 14-item short menu and exits 1. The packaged root lists more available operations. Unknown commands can print the same menu and exit zero with an error on stderr.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/root/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native short menu appears on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/root/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/root/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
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
      "id": "#sort",
      "class": "CommandLineTool",
      "label": "Order and combine BUS records",
      "doc": "Sort by barcode, UMI, equivalence class and flag by default. Equal sorting keys can be collapsed by summing multiplicities. Use flag order before operations that read original read identifiers. Temporary files may be necessary.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "sort"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A sorted BUS file or binary stdout with --pipe.\nExample: sorted.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: A sort with streaming output also needs an explicit temporary prefix.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "threads",
          "label": "Sorting threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--threads"
          },
          "doc": "Purpose: Choose the number of sort workers.\nValue: A positive integer in threads.\nIf omitted: One thread is requested by this release.\nConditions: Values above the detected CPU count are capped.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "memory",
          "label": "Sort memory budget",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--memory",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit the in-memory sort buffers before spilling to temporary files.\nValue: Integer followed by M or G for binary MiB or GiB.\nIf omitted: The native default is 4 GiB.\nConditions: A bare small value below 128 is interpreted in GiB; use units to avoid ambiguity.\nExample: 64M",
          "taffish:cli": {
            "origin": "local",
            "long": "--memory",
            "short": "-m"
          }
        },
        {
          "id": "temp",
          "label": "Temporary sort prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--temp",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where sort writes intermediate runs.\nValue: Writable path prefix, including its parent directory.\nIf omitted: A named-output sort derives a prefix from the output; stdout requires this setting.\nConditions: Use a distinct writable prefix for concurrent sorts.\nExample: sort-tmp",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp",
            "short": "-T"
          }
        },
        {
          "id": "sort_umi",
          "label": "UMI-first order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--umi"
          },
          "doc": "Purpose: Sort first by UMI, then barcode and EC.\nValue: A switch taking no value.\nIf omitted: Use the barcode-first order unless another order is selected.\nConditions: Select a single intended sort order.\nExample: Enable --umi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi",
            "short": "-u"
          }
        },
        {
          "id": "sort_count",
          "label": "Multiplicity-first order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--count"
          },
          "doc": "Purpose: Sort by multiplicity, barcode, UMI and EC.\nValue: A switch taking no value.\nIf omitted: Use the barcode-first order unless another order is selected.\nConditions: Select a single intended sort order.\nExample: Enable --count.",
          "taffish:cli": {
            "origin": "local",
            "long": "--count",
            "short": "-c"
          }
        },
        {
          "id": "sort_flags",
          "label": "Flag and EC order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--flags"
          },
          "doc": "Purpose: Sort by flag, EC, barcode and UMI.\nValue: A switch taking no value.\nIf omitted: Use the barcode-first order unless another order is selected.\nConditions: Use this full spelling for this release.\nExample: Enable --flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flags"
          }
        },
        {
          "id": "sort_flags_bc",
          "label": "Flag and barcode order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--flags-bc"
          },
          "doc": "Purpose: Sort by flag, barcode, UMI and EC.\nValue: A switch taking no value.\nIf omitted: Use the barcode-first order unless another order is selected.\nConditions: Use this full spelling for this release.\nExample: Enable --flags-bc.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flags-bc"
          }
        },
        {
          "id": "no_flags",
          "label": "Reset flags during sort",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--no-flags"
          },
          "doc": "Purpose: Zero flags before grouping. Otherwise identical records differing only in flag can combine their multiplicities.\nValue: A switch taking no value.\nIf omitted: Preserve flags.\nConditions: Use only when original flag information is dispensable.\nExample: Enable --no-flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-flags",
            "short": "-n"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A sorted BUS file or binary stdout with --pipe.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A sorted BUS file or binary stdout with --pipe.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A sorted BUS file or binary stdout with --pipe."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional comparator tie-break details and memory-dependent spill paths are described in the release source."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "stream-needs-temp",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "temp"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "temp"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Streaming sort needs a writable temporary file prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "pipe"
              },
              "value": true
            }
          },
          {
            "key": "positive-threads",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Sorting requires at least one thread.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native sort usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "barcode-order",
            "label": "Sort BUS by barcode and UMI",
            "doc": "Write sorted binary records. Choose memory and temporary location as needed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write sorted binary records. Choose memory and temporary location as needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  }
                ]
              },
              {
                "key": "ignore-flags",
                "doc": "Merge otherwise identical rows whose flag differs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "two-flags.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "memory"
                    },
                    "value": "64M"
                  },
                  {
                    "ref": {
                      "input": "no_flags"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Read two compatible files and use two sorting threads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "part-a.bus"
                      },
                      {
                        "class": "File",
                        "location": "part-b.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "temp"
                    },
                    "value": "sort-tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-barcode-order",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "sort_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_umi"
                          },
                          "value": false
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
                              "input": "sort_count"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_count"
                          },
                          "value": false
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
                              "input": "sort_flags"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags"
                          },
                          "value": false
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
                              "input": "sort_flags_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "sort-umi",
            "label": "Order by UMI first",
            "doc": "Select the UMI first ordering. Compare output keys and multiplicities with the raw records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_umi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the UMI first ordering. Compare output keys and multiplicities with the raw records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "sort_umi"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sort-umi",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sort_umi"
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
                              "input": "sort_count"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_count"
                          },
                          "value": false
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
                              "input": "sort_flags"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags"
                          },
                          "value": false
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
                              "input": "sort_flags_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "sort-count",
            "label": "Order by multiplicity first",
            "doc": "Select the multiplicity first ordering. Compare output keys and multiplicities with the raw records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_count"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the multiplicity first ordering. Compare output keys and multiplicities with the raw records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "sort_count"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sort-count",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sort_count"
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
                              "input": "sort_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_umi"
                          },
                          "value": false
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
                              "input": "sort_flags"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags"
                          },
                          "value": false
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
                              "input": "sort_flags_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "sort-flags",
            "label": "Order by flag then EC",
            "doc": "Select the flag then EC ordering. Compare output keys and multiplicities with the raw records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_flags"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the flag then EC ordering. Compare output keys and multiplicities with the raw records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "sort_flags"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sort-flags",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sort_flags"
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
                              "input": "sort_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_umi"
                          },
                          "value": false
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
                              "input": "sort_count"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_count"
                          },
                          "value": false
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
                              "input": "sort_flags_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "sort-flags-bc",
            "label": "Order by flag then barcode",
            "doc": "Select the flag then barcode ordering. Compare output keys and multiplicities with the raw records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "pipe"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "temp"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "sort_flags_bc"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the flag then barcode ordering. Compare output keys and multiplicities with the raw records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "sorted.bus"
                  },
                  {
                    "ref": {
                      "input": "sort_flags_bc"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sort-flags-bc",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sort_flags_bc"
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
                              "input": "sort_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_umi"
                          },
                          "value": false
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
                              "input": "sort_count"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_count"
                          },
                          "value": false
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
                              "input": "sort_flags"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "sort_flags"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A sorted BUS file or binary stdout with --pipe.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "temp"
              },
              {
                "input": "out"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "temp"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A sorted BUS file or binary stdout with --pipe.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "temp"
                    },
                    "value": "sort-tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "temp"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "temp"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A sorted BUS file or binary stdout with --pipe.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              },
              {
                "input": "temp"
              },
              {
                "input": "out"
              },
              {
                "input": "threads"
              },
              {
                "input": "memory"
              },
              {
                "input": "sort_umi"
              },
              {
                "input": "sort_count"
              },
              {
                "input": "sort_flags"
              },
              {
                "input": "sort_flags_bc"
              },
              {
                "input": "no_flags"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              },
              {
                "input": "temp"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A sorted BUS file or binary stdout with --pipe.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "temp"
                    },
                    "value": "sort-tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "temp"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "temp"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A sorted BUS file or binary stdout with --pipe.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A sorted BUS file or binary stdout with --pipe.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/sort/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_sort.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "label": "Resolve EC overlaps in a flag-sorted BUS file",
      "doc": "Supply interval records grouped by flag, barcode and UMI, with boundaries encoded in pad and indexed ECs. Only the first BUS is consumed. On 512 groups of four boundary records, 2,048 input rows produced 512 merged records of count 1 and pad 0. On 2,048 ordinary count records with a different flag on every row, the same release reported 2,049 read, zero written and 2,048 lost. Count the actual BUS rows and check merged.ec.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "merge"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name a directory for this operation's result files.\nValue: A writable directory path. Its parent must exist.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.\nExample: merged",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Sort by flag/read number and use the matching original source data.\nExample: Use flag-sorted.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus",
              "*.ec",
              "*/*.ec"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only the first BUS is consumed even if extra paths pass the validator. This form accepts a single path or stream."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native merge usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Resolve EC overlaps in a flag-sorted BUS file from named data",
            "doc": "Supply interval records grouped by flag, barcode and UMI, with boundaries encoded in pad and indexed ECs. Only the first BUS is consumed. On 512 groups of four boundary records, 2,048 input rows produced 512 merged records of count 1 and pad 0. On 2,048 ordinary count records with a different flag on every row, the same release reported 2,049 read, zero written and 2,048 lost. Count the actual BUS rows and check merged.ec. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply interval records grouped by flag, barcode and UMI, with boundaries encoded in pad and indexed ECs. Only the first BUS is consumed. On 512 groups of four boundary records, 2,048 input rows produced 512 merged records of count 1 and pad 0. On 2,048 ordinary count records with a different flag on every row, the same release reported 2,049 read, zero written and 2,048 lost. Count the actual BUS rows and check merged.ec. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "flag-sorted.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "merged"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "flag-sorted.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "merged"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "The output directory contains merged.bus and merged.ec. The transcript-name file is not copied. Inspect the written and lost counts on stderr and the contents under the output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/merge/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_merge.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#mash",
      "class": "CommandLineTool",
      "label": "Combine BUS directories and reconcile their transcript tables",
      "doc": "Supply the original BUS directories in order. Each must contain output.bus, matrix.ec and transcripts.txt with matching IDs. Common transcript names get a shared ID. Records are emitted by input directory. In the two-directory fixture the last row of each input was repeated: 12 input records became 14 output rows. Check each input's last record and compare row counts before using the result.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "mash"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name a directory for this operation's result files.\nValue: A writable directory path. Its parent must exist.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.\nExample: combined",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "inputs",
          "label": "Input datasets",
          "type": [
            "null",
            {
              "type": "array",
              "items": "Directory"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Combine the ordered BUS datasets and reconcile transcript IDs.\nValue: One or more directories with output.bus, matrix.ec and transcripts.txt.\nIf omitted: This task requires the named input directories.\nConditions: Each directory must contain the three named files and compatible barcode/UMI lengths. Check duplicate terminal records in the output.\nExample: A and B, in that order."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus",
              "*.ec",
              "*/*.ec",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These tasks require named directories or companion files. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The help lists -t/--threads, which this release's mash parser rejects."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "inputs"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native mash usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Combine BUS directories and reconcile their transcript tables from named data",
            "doc": "Supply the original BUS directories in order. Each must contain output.bus, matrix.ec and transcripts.txt with matching IDs. Common transcript names get a shared ID. Records are emitted by input directory. In the two-directory fixture the last row of each input was repeated: 12 input records became 14 output rows. Check each input's last record and compare row counts before using the result. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the original BUS directories in order. Each must contain output.bus, matrix.ec and transcripts.txt with matching IDs. Common transcript names get a shared ID. Records are emitted by input directory. In the two-directory fixture the last row of each input was repeated: 12 input records became 14 output rows. Check each input's last record and compare row counts before using the result. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "A"
                      },
                      {
                        "class": "Directory",
                        "location": "B"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "combined"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "Read mashed.bus, matrix.ec and transcripts.txt together in the named output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/mash/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_mash.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
      "id": "#cite",
      "class": "CommandLineTool",
      "label": "Read the bustools citation",
      "doc": "Request the native citation text for this release. This query reads no files.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "cite"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native citation text goes to stdout.",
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
          "doc": "The native citation text goes to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/cite/stdout.txt"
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
            "label": "Read the bustools citation",
            "doc": "Request the native citation text for this release. This query reads no files.",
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
                "doc": "Request the native citation text for this release. This query reads no files.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/cite/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native citation text goes to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/cite/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/cite/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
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
      "id": "#version",
      "class": "CommandLineTool",
      "label": "Read the native program version",
      "doc": "Print the upstream binary version. This differs from the host package revision reported by taf-bustools --version.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native stdout contains bustools, version 0.45.1.",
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
          "doc": "Native stdout contains bustools, version 0.45.1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for diagnostics. This query uses no data files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/version/stdout.txt"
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
            "label": "Read the native program version",
            "doc": "Print the upstream binary version. This differs from the host package revision reported by taf-bustools --version.",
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
                "doc": "Print the upstream binary version. This differs from the host package revision reported by taf-bustools --version.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/version/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native stdout contains bustools, version 0.45.1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/version/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for diagnostics. This query uses no data files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/version/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp"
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
      "id": "#text",
      "class": "CommandLineTool",
      "label": "Convert BUS records to a tabular text stream",
      "doc": "Decode each binary BUS record to barcode, UMI, zero-based EC ID and read multiplicity. Optional columns are flag and pad. The native dump alias runs the same operation.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "text"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.\nExample: records.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "flags",
          "label": "Include the flag column",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--flags"
          },
          "doc": "Purpose: Append the record flag as an integer to text output.\nValue: A switch taking no value.\nIf omitted: Omit the flag column.\nConditions: When both optional columns are requested, flag precedes pad.\nExample: Enable --flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flags",
            "short": "-f"
          }
        },
        {
          "id": "pad",
          "label": "Include the pad column",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--pad"
          },
          "doc": "Purpose: Append the record's pad as an integer.\nValue: A switch taking no value.\nIf omitted: Omit the pad column.\nConditions: Reading the resulting text with fromtext does not restore this value.\nExample: Enable --pad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pad",
            "short": "-d"
          }
        },
        {
          "id": "show_all",
          "label": "Show all encoded barcode bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--showAll"
          },
          "doc": "Purpose: Print all 32 encoded barcode positions, including high metadata positions.\nValue: A switch taking no value.\nIf omitted: Print only the barcode length declared in the BUS header.\nConditions: Leading A characters may represent zero high bits.\nExample: Enable --showAll.",
          "taffish:cli": {
            "origin": "local",
            "long": "--showAll",
            "short": "-a"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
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
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "flags"
              },
              {
                "input": "pad"
              },
              {
                "input": "show_all"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native text usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Convert BUS records to a tabular text stream from named data",
            "doc": "Decode each binary BUS record to barcode, UMI, zero-based EC ID and read multiplicity. Optional columns are flag and pad. The native dump alias runs the same operation. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "flags"
              },
              {
                "input": "pad"
              },
              {
                "input": "show_all"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Decode each binary BUS record to barcode, UMI, zero-based EC ID and read multiplicity. Optional columns are flag and pad. The native dump alias runs the same operation. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "records.tsv"
                  }
                ]
              },
              {
                "key": "all-columns",
                "doc": "Inspect the flag and pad columns and high encoded barcode positions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "records.tsv"
                  },
                  {
                    "ref": {
                      "input": "flags"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pad"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "show_all"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "flags"
              },
              {
                "input": "pad"
              },
              {
                "input": "show_all"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "flags"
              },
              {
                "input": "pad"
              },
              {
                "input": "show_all"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "One tab-delimited row per BUS record, in input order, with no header. Select a file or stdout.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/text/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#fromtext",
      "class": "CommandLineTool",
      "label": "Encode tabular BUS records",
      "doc": "Read barcode, UMI, EC ID and multiplicity plus an optional fifth integer flag. The first row establishes barcode and UMI lengths in the BUS header. A sixth pad value is discarded. Round-tripping padded data through text can change records.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "fromtext"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.\nExample: restored.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the table of BUS fields to encode.\nValue: An ordered list of tab-delimited BUS text files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.txt."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite tab-delimited text records stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The parser accepts a hidden --flags spelling without changing how the optional text flag column is read."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native fromtext usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Encode tabular BUS records from named data",
            "doc": "Read barcode, UMI, EC ID and multiplicity plus an optional fifth integer flag. The first row establishes barcode and UMI lengths in the BUS header. A sixth pad value is discarded. Round-tripping padded data through text can change records. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read barcode, UMI, EC ID and multiplicity plus an optional fifth integer flag. The first row establishes barcode and UMI lengths in the BUS header. A sixth pad value is discarded. Round-tripping padded data through text can change records. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.txt"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "restored.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite tab-delimited text records stream to the isolated native command's stdin. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite tab-delimited text records stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite tab-delimited text records stream to the isolated native command's stdin. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.txt from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.txt"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "Binary BUS with an identifying header and one record per parsed row, to a named file or stdout.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/fromtext/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_text.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#correct",
      "class": "CommandLineTool",
      "label": "Correct or replace cell barcodes",
      "doc": "Compare input barcodes with an on-list of equal-length bases. Exact matching and replacement are separate modes. Correction can drop unmatched or ambiguous records. Replacement mode retains unmapped rows. Re-sort the output before downstream counting if replacing values changes their order.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "correct"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.\nExample: corrected.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "onlist",
          "label": "Barcode on-list or replacement table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--onlist",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Identify the allowed correction targets or paired replacements.\nValue: One barcode per line, or two whitespace-separated barcodes per row in correct --replace mode.\nIf omitted: Correction modes require this file.\nConditions: Use the same barcode representation and length as the BUS.\nExample: cells.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--onlist",
            "short": "-w"
          }
        },
        {
          "id": "dump",
          "label": "Correction dump path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--dump",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the table of original and corrected barcodes separately from the BUS.\nValue: Writable text file path provided as the option argument.\nIf omitted: No correction mapping dump is requested.\nConditions: An empty file is possible if no barcode was corrected.\nExample: changes.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--dump",
            "short": "-d"
          }
        },
        {
          "id": "replace",
          "label": "Apply paired barcode replacements",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--replace"
          },
          "doc": "Purpose: Replace source barcodes with destinations from the two-column on-list and preserve unmapped records.\nValue: A switch taking no value.\nIf omitted: Use a regular on-list for correction.\nConditions: Both map columns must use the intended barcode encoding.\nExample: Enable --replace.",
          "taffish:cli": {
            "origin": "local",
            "long": "--replace",
            "short": "-r"
          }
        },
        {
          "id": "nocorrect",
          "label": "Exact on-list matching",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--nocorrect"
          },
          "doc": "Purpose: In ordinary correction mode retain only exact on-list barcodes.\nValue: A switch taking no value.\nIf omitted: Try the native error-correction procedure.\nConditions: Replacement has its own mapping and treatment of unmatched rows.\nExample: Enable --nocorrect.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nocorrect"
          }
        },
        {
          "id": "correct_split",
          "label": "Correct barcode halves separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--split"
          },
          "doc": "Purpose: Construct on-lists for the two halves of a split barcode and match each half.\nValue: A switch taking no value.\nIf omitted: Use the full barcode on-list.\nConditions: Use a matching split-barcode design; verify raw results for ambiguous matches.\nExample: Enable --split.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split",
            "short": "-s"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus",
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
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The native --whitelist spelling is also accepted for --onlist."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "onlist"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native correct usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "correct",
            "label": "Correct against full barcodes",
            "doc": "Correct against the one-column on-list. Check matched, corrected and unresolved counts on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Correct against the one-column on-list. Check matched, corrected and unresolved counts on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "corrected.bus"
                  }
                ]
              },
              {
                "key": "dump",
                "doc": "Keep corrected BUS and a separate correction mapping file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "corrected.bus"
                  },
                  {
                    "ref": {
                      "input": "dump"
                    },
                    "value": "changes.tsv"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "replace"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "replace"
                          },
                          "value": false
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
                              "input": "nocorrect"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nocorrect"
                          },
                          "value": false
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
                              "input": "correct_split"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "correct_split"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "exact",
            "label": "Keep exact barcodes",
            "doc": "Keep existing on-list barcodes and drop rows outside the on-list.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "pipe"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "nocorrect"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep existing on-list barcodes and drop rows outside the on-list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "corrected.bus"
                  },
                  {
                    "ref": {
                      "input": "nocorrect"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-exact",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nocorrect"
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
                              "input": "replace"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "replace"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "replace",
            "label": "Replace barcodes using a paired map",
            "doc": "Use two columns for source and destination. Decode result barcodes to check unmapped rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "replace"
              },
              {
                "input": "pipe"
              },
              {
                "input": "dump"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "replace"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use two columns for source and destination. Decode result barcodes to check unmapped rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "corrected.bus"
                  },
                  {
                    "ref": {
                      "input": "replace"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-replace",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "replace"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "halves",
            "label": "Correct split barcode halves",
            "doc": "Treat barcode halves separately against a matching full-length on-list; count outcomes from the diagnostic summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "pipe"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "out"
              },
              {
                "input": "correct_split"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Treat barcode halves separately against a matching full-length on-list; count outcomes from the diagnostic summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "corrected.bus"
                  },
                  {
                    "ref": {
                      "input": "correct_split"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-halves",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "correct_split"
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
                              "input": "replace"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "replace"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "onlist"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "onlist"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "dump"
              },
              {
                "input": "replace"
              },
              {
                "input": "nocorrect"
              },
              {
                "input": "correct_split"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "onlist"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "Corrected BUS records in a file or stdout, a correction summary on stderr, and an optional mapping dump.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/correct/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_correct.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "label": "Build a barcode-by-feature count matrix",
      "doc": "Use barcode/UMI/EC-sorted BUS and tables from the same index. Matrix Market uses one-based rows and columns. Rows follow .barcodes.txt. Columns follow .genes.txt with --genecounts and .ec.txt otherwise. Default entries count resolved UMIs. On the example six BUS records represent six barcode/UMI pairs and 30 reads; enabling --cm or gene raw counts yields a matrix sum of 30. Read each matrix with its own axes.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "count"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output prefix or directory for this operation's companion files.\nValue: A plain file prefix, or a directory ending in /. The release appends output directly to an existing directory name, so omitting the trailing slash can write siblings.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.\nExample: counts",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "genes",
          "label": "Transcript-to-gene map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--genemap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign transcript IDs to gene features.\nValue: Text rows with transcript name then gene name.\nIf omitted: This command requires the map with the same transcript names as its EC index.\nConditions: Names must agree with the transcript table from the same index.\nExample: genes.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemap",
            "short": "-g"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "gene_counts",
          "label": "Gene count columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--genecounts"
          },
          "doc": "Purpose: Aggregate to gene columns and write their names.\nValue: A switch taking no value.\nIf omitted: Use equivalence-class columns.\nConditions: Supply gene, transcript and EC maps for either counting mode.\nExample: Enable --genecounts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genecounts"
          }
        },
        {
          "id": "umi_gene",
          "label": "Gene-level UMI collapsing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--umi-gene"
          },
          "doc": "Purpose: Apply gene-level collapsing to UMI evidence.\nValue: A switch taking no value.\nIf omitted: Use the default barcode/UMI counting procedure.\nConditions: Incompatible with multiplicity, histogram, non-unit downsampling or raw-count mode.\nExample: Enable --umi-gene.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi-gene"
          }
        },
        {
          "id": "multiplicity",
          "label": "Count record multiplicities",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--cm"
          },
          "doc": "Purpose: Accumulate read multiplicities instead of counting resolved UMIs.\nValue: A switch taking no value.\nIf omitted: Count resolved UMIs.\nConditions: Do not combine with EM, gene-level UMI collapsing, histograms, non-unit downsampling or raw counts.\nExample: Enable --cm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cm"
          }
        },
        {
          "id": "raw",
          "label": "Raw gene counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--rawcounts"
          },
          "doc": "Purpose: Accumulate raw gene counts from the underlying read multiplicities.\nValue: A switch taking no value.\nIf omitted: Use the ordinary UMI or separately selected counting mode.\nConditions: Requires --genecounts. Incompatible with EM, gene-level UMI collapsing and --cm.\nExample: Enable --rawcounts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rawcounts"
          }
        },
        {
          "id": "hist",
          "label": "Count-abundance histograms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--hist"
          },
          "doc": "Purpose: Write UMI abundance histograms and complexity summaries alongside count output.\nValue: A switch taking no value.\nIf omitted: Skip the histograms required by predict.\nConditions: Use gene counts to prepare predict input. Incompatible with --cm and gene-level UMI collapsing.\nExample: Enable --hist.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hist"
          }
        },
        {
          "id": "multimap",
          "label": "Include multi-gene assignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--multimapping"
          },
          "doc": "Purpose: Include records compatible with multiple genes in the selected count procedure.\nValue: A switch taking no value.\nIf omitted: Use the default treatment of ambiguous gene assignments.\nConditions: The native checker rejects simultaneous EM and multimapping.\nExample: Enable --multimapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multimapping",
            "short": "-m"
          }
        },
        {
          "id": "em",
          "label": "Estimate ambiguous counts by EM",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--em"
          },
          "doc": "Purpose: Enable the release's EM allocation procedure.\nValue: A switch taking no value.\nIf omitted: Do not request EM allocation.\nConditions: The native checker rejects EM with --cm, raw counts, multimapping or split output.\nExample: Enable --em.",
          "taffish:cli": {
            "origin": "local",
            "long": "--em"
          }
        },
        {
          "id": "downsample",
          "label": "Downsampling factor",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--downsample"
          },
          "doc": "Purpose: Subsample read observations during UMI counting.\nValue: A fractional sampling factor. Use 1 for no downsampling.\nIf omitted: The native factor is 1.\nConditions: A non-unit value conflicts with --cm and gene-level UMI collapsing. A sampled matrix can differ between runs.\nExample: 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--downsample",
            "short": "-d"
          }
        },
        {
          "id": "split_tx",
          "label": "Transcripts defining the second matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--split",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Partition count output according to membership in this transcript set.\nValue: Text file with transcript identifiers, one per line.\nIf omitted: Write a single count matrix.\nConditions: Check the second and ambiguous matrices as well as the primary matrix. EM is incompatible.\nExample: tx.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--split",
            "short": "-s"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
          "outputBinding": {
            "glob": [
              "*.mtx",
              "*/*.mtx",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "em-options",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "multimap"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "multimap"
                      },
                      "value": false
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
                          "input": "multiplicity"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "multiplicity"
                      },
                      "value": false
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
                          "input": "raw"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "raw"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "split_tx"
                    }
                  }
                }
              ]
            },
            "doc": "EM conflicts with multimapping, multiplicity, raw gene counts and transcript-split output.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "em"
              },
              "value": true
            }
          },
          {
            "key": "gene-umi-options",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "multiplicity"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "multiplicity"
                      },
                      "value": false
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
                          "input": "raw"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "raw"
                      },
                      "value": false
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
                          "input": "hist"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hist"
                      },
                      "value": false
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
                          "input": "downsample"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "downsample"
                      },
                      "value": 1.0
                    }
                  ]
                }
              ]
            },
            "doc": "Gene-level UMI collapsing conflicts with multiplicity, raw counts, histograms and non-unit downsampling.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "umi_gene"
              },
              "value": true
            }
          },
          {
            "key": "multiplicity-options",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "raw"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "raw"
                      },
                      "value": false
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
                          "input": "hist"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hist"
                      },
                      "value": false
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
                          "input": "downsample"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "downsample"
                      },
                      "value": 1.0
                    }
                  ]
                }
              ]
            },
            "doc": "Counting multiplicities conflicts with raw counts, histograms and non-unit downsampling.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "multiplicity"
              },
              "value": true
            }
          },
          {
            "key": "raw-needs-genes",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_counts"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "gene_counts"
                  },
                  "value": true
                }
              ]
            },
            "doc": "Raw counts require gene columns.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "raw"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native count usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "ec",
            "label": "Count barcode UMIs by equivalence class",
            "doc": "Read the matching mappings and sorted BUS. Look up one-based matrix rows in .barcodes.txt and columns in .ec.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the matching mappings and sorted BUS. Look up one-based matrix rows in .barcodes.txt and columns in .ec.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ec",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "gene_counts"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "gene_counts"
                          },
                          "value": false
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
                              "input": "multiplicity"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "multiplicity"
                          },
                          "value": false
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
                              "input": "raw"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "raw"
                          },
                          "value": false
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
                              "input": "hist"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hist"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "split_tx"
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
                              "input": "umi_gene"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_gene"
                          },
                          "value": false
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
                              "input": "em"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "em"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "gene",
            "label": "Count barcode UMIs by gene",
            "doc": "Use gene columns and inspect .genes.txt for the matrix order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use gene columns and inspect .genes.txt for the matrix order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "multimapping",
                "doc": "Use the native multimapping policy on UMI assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "multimap"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "subsample",
                "doc": "Subsample the reads with factor 0.5 before counting. Compare the retained counts with the starting BUS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "downsample"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gene",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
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
                              "input": "multiplicity"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "multiplicity"
                          },
                          "value": false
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
                              "input": "raw"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "raw"
                          },
                          "value": false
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
                              "input": "hist"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hist"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "split_tx"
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
                              "input": "umi_gene"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "umi_gene"
                          },
                          "value": false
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
                              "input": "em"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "em"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "multiplicities",
            "label": "Sum read multiplicity by gene",
            "doc": "Use the read multiplicity in each BUS record. Compare the result with the raw BUS count column.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "multiplicity"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the read multiplicity in each BUS record. Compare the result with the raw BUS count column.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "multiplicity"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-multiplicities",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "multiplicity"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "raw-genes",
            "label": "Write raw gene counts",
            "doc": "Use gene mode and raw counts to report read-level entries. Keep the row and gene-name files with the matrix.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "raw"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "raw"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use gene mode and raw counts to report read-level entries. Keep the row and gene-name files with the matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-raw-genes",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "raw"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "abundance",
            "label": "Prepare input for depth prediction",
            "doc": "Write the count matrix and abundance histograms from one index, retaining .hist.txt for predict.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "hist"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "hist"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the count matrix and abundance histograms from one index, retaining .hist.txt for predict.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hist"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-abundance",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "hist"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "split",
            "label": "Partition by a transcript set",
            "doc": "Read primary, second and ambiguous Matrix Market files against the same row and column labels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "split_tx"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read primary, second and ambiguous Matrix Market files against the same row and column labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "split_tx"
                    },
                    "value": {
                      "class": "File",
                      "location": "tx.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split_tx"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "gene-umi",
            "label": "Collapse UMIs at gene level",
            "doc": "Use gene-level UMI collapsing and inspect the gene matrix.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use gene-level UMI collapsing and inspect the gene matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "umi_gene"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gene-umi",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "umi_gene"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "em",
            "label": "Estimate ambiguous counts",
            "doc": "Use EM with the matching mapping files and inspect the count estimates, including fractional values if present.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "em"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "em"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use EM with the matching mapping files and inspect the count estimates, including fractional values if present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gene_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "em"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-em",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gene_counts"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "em"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "gene_counts"
              },
              {
                "input": "umi_gene"
              },
              {
                "input": "multiplicity"
              },
              {
                "input": "raw"
              },
              {
                "input": "hist"
              },
              {
                "input": "multimap"
              },
              {
                "input": "em"
              },
              {
                "input": "downsample"
              },
              {
                "input": "split_tx"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "Prefix.mtx and prefix.barcodes.txt plus prefix.genes.txt or prefix.ec.txt. --split adds .2.mtx and .ambiguous.mtx on the same axes. --hist can add .hist.txt, .CUPerCell.txt and .cu.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/count/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_count.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#predict",
      "class": "CommandLineTool",
      "label": "Estimate counts at a different read depth",
      "doc": "Start with a count --genecounts --hist prefix and all four companion files. The numerical fit estimates counts at a depth multiplier. Read the input count matrix and histograms alongside the output matrix and fitted parameters. The corrected counts are estimates, not newly observed reads.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "predict"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output prefix or directory for this operation's companion files.\nValue: A plain file prefix, or a directory ending in /. The release appends output directly to an existing directory name, so omitting the trailing slash can write siblings.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.\nExample: forecast",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "depth",
          "label": "Sequencing-depth multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--predict_t"
          },
          "doc": "Purpose: Set the depth at which the fitted count model predicts values.\nValue: A multiplier relative to the observed read total.\nIf omitted: No prediction range is set and the native validator rejects it.\nConditions: Use a positive multiplier for extrapolation; zero is rejected.\nExample: 2.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--predict_t",
            "short": "-t"
          }
        },
        {
          "id": "input",
          "label": "Measured matrix prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the measured count matrix and its three accompanying tables.\nValue: Shared path prefix whose .mtx, .genes.txt, .barcodes.txt and .hist.txt files all exist.\nIf omitted: Prediction requires the prefix of the measured matrix and its three companion files.\nConditions: Use matching count --genecounts --hist output. All four resources must be visible under the same prefix when the launcher runs. With a directory ending in / the native program looks for output.mtx and the corresponding output.* tables inside it.\nExample: Use measure."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
          "outputBinding": {
            "glob": [
              "*.mtx",
              "*/*.mtx",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "These tasks require named directories or companion files. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "A path prefix represents four companion input files. Running the CWL requires a working directory or shared filesystem where the native prefix resolves. A string prefix does not stage these files."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "depth"
              },
              {
                "input": "input"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonzero-depth",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "depth"
              },
              "value": 0
            },
            "doc": "The native validator rejects a zero prediction multiplier.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "depth"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native predict usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Estimate counts at a different read depth from named data",
            "doc": "Start with a count --genecounts --hist prefix and all four companion files. The numerical fit estimates counts at a depth multiplier. Read the input count matrix and histograms alongside the output matrix and fitted parameters. The corrected counts are estimates, not newly observed reads. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "depth"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "depth"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start with a count --genecounts --hist prefix and all four companion files. The numerical fit estimates counts at a depth multiplier. Read the input count matrix and histograms alongside the output matrix and fitted parameters. The corrected counts are estimates, not newly observed reads. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": "measure"
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": 2.0
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "forecast"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "input"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "input"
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
                            "input": "depth"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "depth"
                            },
                            "value": 0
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "The output prefix gains .mtx, .nb_params.txt, .barcodes.txt and .genes.txt. The parameter table includes gene, mu, size, UMIs and counts.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/predict/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_predict.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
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
      "id": "#umicorrect",
      "class": "CommandLineTool",
      "label": "Correct UMIs within barcode groups",
      "doc": "Use a barcode-sorted BUS file and its original transcript, EC and gene maps. The release writes corrected BUS records. Count matrices are a separate subsequent operation. Read the binary header and decoded rows to inspect corrections.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "umicorrect"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A binary BUS stream or named BUS file. The read count is written to stderr.\nExample: umi-corrected.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "genes",
          "label": "Transcript-to-gene map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--genemap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign transcript IDs to gene features.\nValue: Text rows with transcript name then gene name.\nIf omitted: This command requires the map with the same transcript names as its EC index.\nConditions: Names must agree with the transcript table from the same index.\nExample: genes.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemap",
            "short": "-g"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A binary BUS stream or named BUS file. The read count is written to stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A binary BUS stream or named BUS file. The read count is written to stderr.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A binary BUS stream or named BUS file. The read count is written to stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native umicorrect usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Correct UMIs within barcode groups from named data",
            "doc": "Use a barcode-sorted BUS file and its original transcript, EC and gene maps. The release writes corrected BUS records. Count matrices are a separate subsequent operation. Read the binary header and decoded rows to inspect corrections. A binary BUS stream or named BUS file. The read count is written to stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a barcode-sorted BUS file and its original transcript, EC and gene maps. The release writes corrected BUS records. Count matrices are a separate subsequent operation. Read the binary header and decoded rows to inspect corrections. A binary BUS stream or named BUS file. The read count is written to stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "umi-corrected.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A binary BUS stream or named BUS file. The read count is written to stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A binary BUS stream or named BUS file. The read count is written to stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A binary BUS stream or named BUS file. The read count is written to stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A binary BUS stream or named BUS file. The read count is written to stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A binary BUS stream or named BUS file. The read count is written to stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A binary BUS stream or named BUS file. The read count is written to stderr.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/umicorrect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_umicorrect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#capture",
      "class": "CommandLineTool",
      "label": "Select records matching a capture list",
      "doc": "Select one native match field: barcode, UMI, flag, or transcript. List tokens must match that representation. Transcript selection uses the companion transcript names and EC map. Complement reverses the choice of matching rows.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "capture"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.\nExample: selected.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "capture_list",
          "label": "Values to select",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--capture",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select observations belonging to the chosen match field.\nValue: One barcode, UMI, integer flag or transcript name per line.\nIf omitted: No selection list is available; this task requires one.\nConditions: The list format must agree with the selected match field.\nExample: cells.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--capture",
            "short": "-c"
          }
        },
        {
          "id": "cap_bc",
          "label": "Match barcodes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--barcode"
          },
          "doc": "Purpose: Interpret the capture list as encoded cell barcodes.\nValue: A switch taking no value.\nIf omitted: A different explicit capture field is needed.\nConditions: Use one match field for the intended selection.\nExample: Enable --barcode.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode",
            "short": "-b"
          }
        },
        {
          "id": "cap_umi",
          "label": "Match UMIs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--umis"
          },
          "doc": "Purpose: Interpret the capture list as UMI sequences.\nValue: A switch taking no value.\nIf omitted: A different explicit capture field is needed.\nConditions: Use one match field for the intended selection.\nExample: Enable --umis.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umis",
            "short": "-u"
          }
        },
        {
          "id": "cap_flag",
          "label": "Match integer flags",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--flags"
          },
          "doc": "Purpose: Interpret list values as BUS flags.\nValue: A switch taking no value.\nIf omitted: A different explicit capture field is needed.\nConditions: Use flags from the original BUS encoding.\nExample: Enable --flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flags",
            "short": "-F"
          }
        },
        {
          "id": "cap_tx",
          "label": "Match transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--transcripts"
          },
          "doc": "Purpose: Retain records compatible with the listed transcripts.\nValue: A switch taking no value.\nIf omitted: A different explicit capture field is needed.\nConditions: Supply the transcript names and EC table.\nExample: Enable --transcripts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--transcripts",
            "short": "-s"
          }
        },
        {
          "id": "complement",
          "label": "Select records outside the set",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--complement"
          },
          "doc": "Purpose: Invert the membership test for the chosen capture field.\nValue: A switch taking no value.\nIf omitted: Retain matches.\nConditions: Apply to the same list and match field used for positive selection.\nExample: Enable --complement.",
          "taffish:cli": {
            "origin": "local",
            "long": "--complement",
            "short": "-x"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The hidden --combo path fails output-directory validation in both the existing and absent directory tests."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "transcript-maps",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ecs"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "names"
                  }
                }
              ]
            },
            "doc": "Transcript selection needs both index companion tables.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "cap_tx"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native capture usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "by-bc",
            "label": "Select matching barcodes",
            "doc": "Supply the barcodes list and BUS. Read selected records from the named BUS.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "pipe"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_bc"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the barcodes list and BUS. Read selected records from the named BUS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.bus"
                  },
                  {
                    "ref": {
                      "input": "cap_bc"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-by-bc",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_bc"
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
                              "input": "cap_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_umi"
                          },
                          "value": false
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
                              "input": "cap_flag"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_flag"
                          },
                          "value": false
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
                              "input": "cap_tx"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_tx"
                          },
                          "value": false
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
                              "input": "complement"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "complement"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "by-umi",
            "label": "Select matching UMIs",
            "doc": "Supply the UMIs list and BUS. Read selected records from the named BUS.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "pipe"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_umi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the UMIs list and BUS. Read selected records from the named BUS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "tags.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.bus"
                  },
                  {
                    "ref": {
                      "input": "cap_umi"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-by-umi",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_umi"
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
                              "input": "cap_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_bc"
                          },
                          "value": false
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
                              "input": "cap_flag"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_flag"
                          },
                          "value": false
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
                              "input": "cap_tx"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_tx"
                          },
                          "value": false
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
                              "input": "complement"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "complement"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "by-flag",
            "label": "Select matching flags",
            "doc": "Supply the flags list and BUS. Read selected records from the named BUS.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "pipe"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_flag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the flags list and BUS. Read selected records from the named BUS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "flags.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.bus"
                  },
                  {
                    "ref": {
                      "input": "cap_flag"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-by-flag",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_flag"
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
                              "input": "cap_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_bc"
                          },
                          "value": false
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
                              "input": "cap_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_umi"
                          },
                          "value": false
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
                              "input": "cap_tx"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_tx"
                          },
                          "value": false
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
                              "input": "complement"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "complement"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "by-tx",
            "label": "Select matching transcripts",
            "doc": "Supply the transcripts list and BUS. Read selected records from the named BUS.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "pipe"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "complement"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the transcripts list and BUS. Read selected records from the named BUS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "tx.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.bus"
                  },
                  {
                    "ref": {
                      "input": "cap_tx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-by-tx",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_tx"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                              "input": "cap_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_bc"
                          },
                          "value": false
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
                              "input": "cap_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_umi"
                          },
                          "value": false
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
                              "input": "cap_flag"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cap_flag"
                          },
                          "value": false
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
                              "input": "complement"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "complement"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "complement",
            "label": "Keep barcodes outside the list",
            "doc": "Invert the selected barcode set; the complement file contains unmatched barcode groups.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "out"
              },
              {
                "input": "complement"
              },
              {
                "input": "pipe"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "out"
              },
              {
                "input": "complement"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Invert the selected barcode set; the complement file contains unmatched barcode groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cap_bc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.bus"
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-complement",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_bc"
                      },
                      "value": true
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "complement"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cap_bc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_bc"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "cap_umi"
              },
              {
                "input": "cap_flag"
              },
              {
                "input": "cap_tx"
              },
              {
                "input": "complement"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "capture_list"
              },
              {
                "input": "cap_bc"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "capture_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cap_bc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "capture_list"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cap_bc"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A BUS header and the selected records in original order, to a file or stdout. Read selection totals on stderr.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/capture/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_capture.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#allowlist",
      "class": "CommandLineTool",
      "label": "Derive an on-list of cell barcodes",
      "doc": "Read one barcode-sorted BUS and sum read multiplicities for each barcode group. A fixed threshold of 4 retains GGGG and TTTT in the fixture (5 and 20 reads). Omitted or zero requests the native estimate. On this small fixture its estimated threshold was zero and TTTT appeared twice; check unique barcodes and counts in the text file. Aliases whitelist and onlist share this entry.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "allowlist"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. One barcode per line in the output file. The threshold and number written appear on stderr.\nExample: cells.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum barcode read support",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--threshold"
          },
          "doc": "Purpose: Retain groups whose summed multiplicities reach the cutoff.\nValue: A nonnegative count. Zero requests estimation.\nIf omitted: Estimate the threshold from the BUS input.\nConditions: A small input can yield threshold zero and duplicate barcode lines. Negative values are rejected.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--threshold",
            "short": "-f"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. One barcode per line in the output file. The threshold and number written appear on stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "One barcode per line in the output file. The threshold and number written appear on stderr.",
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
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. One barcode per line in the output file. The threshold and number written appear on stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "threshold"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threshold-nonnegative",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threshold"
              },
              "value": 0
            },
            "doc": "The threshold can be zero for estimation or a positive fixed count.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threshold"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native allowlist usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "estimate",
            "label": "Estimate the barcode cutoff",
            "doc": "Estimate internally. Check stderr for the computed threshold and compare output lines with distinct barcodes, particularly for small inputs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "threshold"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Estimate internally. Check stderr for the computed threshold and compare output lines with distinct barcodes, particularly for small inputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.txt"
                  }
                ]
              },
              {
                "key": "zero",
                "doc": "Zero explicitly requests the same estimation path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.txt"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-estimate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "threshold"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "threshold"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "cutoff",
            "label": "Use a fixed barcode support cutoff",
            "doc": "Sum read multiplicities by barcode and use a positive count threshold. Inspect the output text file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "threshold"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "threshold"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Sum read multiplicities by barcode and use a positive count threshold. Inspect the output text file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.txt"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 4
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cutoff",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "threshold"
                      }
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "threshold"
                      },
                      "value": 0
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. One barcode per line in the output file. The threshold and number written appear on stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "threshold"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. One barcode per line in the output file. The threshold and number written appear on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "cells.txt"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. One barcode per line in the output file. The threshold and number written appear on stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "One barcode per line in the output file. The threshold and number written appear on stderr.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/allowlist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_whitelist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#project",
      "class": "CommandLineTool",
      "label": "Map barcode, UMI or transcript identifiers",
      "doc": "Apply a two-column mapping to one BUS. A barcode or UMI absent from its map is kept. Transcript projection writes a new EC map and gene names and can clear flags. Use the supported singular --umi. The --umis spelling in native help is inaccurate. --flags produced a zero-byte file on the release fixture. In UMI mode use a named binary output because piping adds a text line before the BUS header. Barcode and transcript projection also have tested stdout modes.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "project"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Barcode and transcript --pipe tasks can emit a valid BUS without -o, with a missing-output diagnostic. A named-output task requires a destination.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.\nExample: mapped.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Barcode and transcript projection can emit a clean BUS. UMI projection mixes a text line with the binary header. Supplying --output together with --pipe can truncate the named file.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "mapping",
          "label": "Source-to-destination mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Rename barcode, UMI or transcript identifiers.\nValue: Two whitespace-separated columns, source followed by destination.\nIf omitted: Required for projection.\nConditions: The format of both columns must match the projection mode.\nExample: map.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--map",
            "short": "-m"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: The native barcode-only mode can still write replacements and print missing-map diagnostics. Supply the original index tables for the documented tasks.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: The native barcode-only mode can still write replacements and print missing-map diagnostics. Supply the original index tables for the documented tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "proj_bc",
          "label": "Project barcodes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--barcode"
          },
          "doc": "Purpose: Replace barcodes present in the map and retain other rows.\nValue: A switch taking no value.\nIf omitted: Barcode is the native default.\nConditions: Use one intended projection mode.\nExample: Enable --barcode.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode",
            "short": "-b"
          }
        },
        {
          "id": "proj_umi",
          "label": "Project UMI values",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--umi"
          },
          "doc": "Purpose: Replace UMIs found in the map and keep unmatched UMIs.\nValue: A switch taking no value.\nIf omitted: Project barcodes unless a different projection is selected.\nConditions: Use --umi, singular. Prefer named output so progress text cannot enter a BUS stream.\nExample: Enable --umi.",
          "taffish:cli": {
            "origin": "local",
            "long": "--umi",
            "short": "-u"
          }
        },
        {
          "id": "proj_tx",
          "label": "Transcript projection directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select transcript projection and write a new EC and gene-name table here.\nValue: Writable directory path passed as a separate argument to -s.\nIf omitted: No transcript projection is requested.\nConditions: The long optional-argument spelling requires a joined argument for reliable parsing. Supply the gene mapping, EC and names.\nExample: mapping-out",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus",
              "*.ec",
              "*/*.ec",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native --flags has no productive dispatch branch. Transcript projection uses -s DIRECTORY; the native long spelling is --transcripts=DIRECTORY. UMI projection needs a named file to keep map diagnostics out of the binary data."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native project usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "barcodes",
            "label": "Rename barcodes",
            "doc": "Read two-column barcode replacements and name a writable BUS result. Unmapped rows retain their barcodes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two-column barcode replacements and name a writable BUS result. Unmapped rows retain their barcodes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bus"
                  }
                ]
              },
              {
                "key": "explicit",
                "doc": "Explicit barcode mode uses the same mapping and preserves unmatched rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bus"
                  },
                  {
                    "ref": {
                      "input": "proj_bc"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-barcodes",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "proj_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_umi"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "proj_tx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "umis",
            "label": "Rename UMIs",
            "doc": "A named BUS separates binary data from stdout diagnostics. Check mapped and unmapped UMIs in the output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "pipe"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_umi"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A named BUS separates binary data from stdout diagnostics. Check mapped and unmapped UMIs in the output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bus"
                  },
                  {
                    "ref": {
                      "input": "proj_umi"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-umis",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "proj_umi"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "proj_tx"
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
                              "input": "proj_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "transcripts",
            "label": "Project transcripts to a new feature table",
            "doc": "Supply the original EC and transcript names, the transcript-to-gene mapping, a writable result file and a separate mapping directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "pipe"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_tx"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the original EC and transcript names, the transcript-to-gene mapping, a writable result file and a separate mapping directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bus"
                  },
                  {
                    "ref": {
                      "input": "proj_tx"
                    },
                    "value": "mapping-out"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcripts",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "proj_tx"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "proj_tx"
                          },
                          "value": ""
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
                              "input": "proj_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_umi"
                          },
                          "value": false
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
                              "input": "proj_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_bc"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts",
              "projection-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapped.bus"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Stream barcode replacements",
            "doc": "The release can report a missing output file on stderr while writing a valid BUS to stdout. Check its header and rows. Passing -o together with --pipe can create or empty that path.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The release can report a missing output file on stderr while writing a valid BUS to stdout. Check its header and rows. Passing -o together with --pipe can create or empty that path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "proj_bc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "proj_bc"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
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
                              "input": "proj_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_umi"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "proj_tx"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "transcripts-stdout",
            "label": "Stream projected BUS and save its new feature tables",
            "doc": "The release can report a missing output file on stderr while writing a valid BUS to stdout. Check its header and rows. Passing -o together with --pipe can create or empty that path. Read the genes and EC table from the directory supplied to -s.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "proj_bc"
              },
              {
                "input": "proj_umi"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "mapping"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "proj_tx"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The release can report a missing output file on stderr while writing a valid BUS to stdout. Check its header and rows. Passing -o together with --pipe can create or empty that path. Read the genes and EC table from the directory supplied to -s.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "mapping"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "proj_tx"
                    },
                    "value": "mapping-out"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcripts-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mapping"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "proj_tx"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "proj_tx"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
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
                              "input": "proj_bc"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_bc"
                          },
                          "value": false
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
                              "input": "proj_umi"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "proj_umi"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "projection-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A mapped BUS file or the selected barcode/transcript stdout stream. Transcript mode also writes matrix.ec and genes.txt inside its separate directory. UMI mode prints map diagnostics on stdout.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            }
          },
          {
            "key": "projection-index",
            "label": "Projected feature index",
            "doc": "Read matrix.ec and genes.txt inside the directory supplied to -s, together with the projected BUS.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/project/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_project.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "proj_tx"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#inspect",
      "class": "CommandLineTool",
      "label": "Inspect BUS record, barcode and read counts",
      "doc": "Read one barcode-sorted BUS. numRecords counts stored rows; numReads sums their multiplicities. numUMIs counts distinct UMI values globally, while numBarcodeUMIs counts barcode/UMI pairs. numSingleton is the sum of reads associated with single-target ECs when the EC map is supplied. The Good–Toulmin values estimate additional observations at twice the depth. On the fixture per-barcode totals are 2, 3, 5 and 20: mean 7.5, arithmetic median 4, release medianReadsPerBarcode 5. Inspect the original BUS rows when interpreting this field. On-list barcode and read percentages use different denominators (2/4 and 22/30 here).",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "inspect"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Without -o, inspect writes plain text to stdout.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.\nExample: inspection.json",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Select the normal stdout report when no JSON path is set.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: For inspect the named JSON output takes precedence.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Basic BUS metrics remain available. Target-set metrics require this map.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "onlist",
          "label": "Barcode membership list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--onlist",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compute the fraction of distinct barcodes on the list and the fraction of reads assigned to those barcodes.\nValue: One full barcode per line.\nIf omitted: Omit the on-list metrics and retain the basic BUS report.\nConditions: Use barcodes of the length encoded in this BUS. Compare distinct cell barcodes and summed read multiplicities separately.\nExample: cells.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--onlist",
            "short": "-w"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The native --whitelist spelling is also accepted for --onlist."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "ecs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native inspect usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "text-report",
            "label": "Read summary on stdout",
            "doc": "Use one sorted BUS. Read plain text on stdout; totals weight multiplicities and use distinct barcode or UMI counts as labelled.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "ecs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one sorted BUS. Read plain text on stdout; totals weight multiplicities and use distinct barcode or UMI counts as labelled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  }
                ]
              },
              {
                "key": "pipe",
                "doc": "Explicitly select the plain text stdout report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-text-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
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
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "json",
            "label": "Save machine-readable metrics",
            "doc": "Write a JSON report. Supply the on-list and EC map for membership percentages and target statistics.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "ecs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write a JSON report. Supply the on-list and EC map for membership percentages and target statistics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "inspection.json"
                  }
                ]
              },
              {
                "key": "with-maps",
                "doc": "Compare two of four distinct barcodes on the on-list with 22 of 30 reads on that list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "inspection.json"
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "onlist"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-json",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "ecs"
              },
              {
                "input": "onlist"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "Plain text on stdout by default. -o writes a named JSON report and takes precedence over -p in this version.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/inspect/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_inspect.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#linker",
      "class": "CommandLineTool",
      "label": "Remove a segment from each barcode",
      "doc": "Specify a zero-based start (inclusive) and end (exclusive). Removing [1,3) from four-base barcodes produced two-base codes, and removing [0,3) produced valid one-base codes. Trimming to the right boundary on the fixed linux/arm64 image produced barcode words outside the shortened header's range. Check the full raw barcode word as well as the header length. UMIs, ECs and multiplicities were retained.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "linker"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.\nExample: trimmed.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "start",
          "label": "First barcode position to remove",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--start"
          },
          "doc": "Purpose: Set the inclusive start of the excised interval.\nValue: Zero-based base index.\nIf omitted: Start at position zero.\nConditions: Choose 0 <= start < end <= the barcode length and leave at least one base.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--start",
            "short": "-s"
          }
        },
        {
          "id": "end",
          "label": "First barcode position to keep after removal",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--end"
          },
          "doc": "Purpose: Set the exclusive end of the removed interval.\nValue: Zero-based end coordinate.\nIf omitted: Use the barcode length declared by the input header.\nConditions: The interval must fit the barcode and leave at least one base. Omitting both bounds requests removal of the whole barcode and fails.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--end",
            "short": "-e"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native linker usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "interval",
            "label": "Remove an internal barcode interval",
            "doc": "Remove [1,3) of each four-base barcode. Count remaining bases against the BUS header.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Remove [1,3) of each four-base barcode. Count remaining bases against the BUS header.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "end"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "trimmed.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interval",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "start"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "end"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "leading",
            "label": "Remove a barcode prefix",
            "doc": "Set the exclusive end and let the start default to zero. Leave at least one base.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "end"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "start"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "end"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the exclusive end and let the start default to zero. Leave at least one base.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "end"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "trimmed.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-leading",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "end"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "start"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "trailing",
            "label": "Inspect the release's suffix-removal output",
            "doc": "Set the start to 1 and let the end reach the four-base barcode boundary. In the tested linux/arm64 release the header declares one base, but the encoded values for CCCC, GGGG and TTTT are 86, 172 and 258. A one-base barcode can only encode 0 through 3. Compare raw 64-bit barcode words with the header before using this output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "end"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the start to 1 and let the end reach the four-base barcode boundary. In the tested linux/arm64 release the header declares one base, but the encoded values for CCCC, GGGG and TTTT are 86, 172 and 258. A one-base barcode can only encode 0 through 3. Compare raw 64-bit barcode words with the header before using this output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "trimmed.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trailing",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "start"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "end"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "end"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "start"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "end"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "start"
              },
              {
                "input": "end"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "end"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "start"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "end"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A BUS file or stdout with a shortened barcode-length header. For suffix removal compare the raw integers with the permitted range for that length.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/linker/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_linker.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#collapse",
      "class": "CommandLineTool",
      "label": "Convert transcript equivalence classes to gene indices",
      "doc": "Resolve grouped barcode/UMI observations with matching EC, transcript and gene tables. Inspect the gene list together with the new BUS. Read the count of discarded UMIs on stderr. This operation does not create a Matrix Market count table.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "collapse"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output prefix or directory for this operation's companion files.\nValue: A plain file prefix, or a directory ending in /. The release appends output directly to an existing directory name, so omitting the trailing slash can write siblings.\nIf omitted: A prefix is required even with --pipe because the gene-name companion is written to disk.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.\nExample: collapsed",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: A prefix supplied via --output is still required for the .genes.txt companion.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "genes",
          "label": "Transcript-to-gene map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--genemap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign transcript IDs to gene features.\nValue: Text rows with transcript name then gene name.\nIf omitted: This command requires the map with the same transcript names as its EC index.\nConditions: Names must agree with the transcript table from the same index.\nExample: genes.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemap",
            "short": "-g"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native collapse usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Convert transcript equivalence classes to gene indices from named data",
            "doc": "Resolve grouped barcode/UMI observations with matching EC, transcript and gene tables. Inspect the gene list together with the new BUS. Read the count of discarded UMIs on stderr. This operation does not create a Matrix Market count table. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Resolve grouped barcode/UMI observations with matching EC, transcript and gene tables. Inspect the gene list together with the new BUS. Read the count of discarded UMIs on stderr. This operation does not create a Matrix Market count table. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "collapsed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "collapsed"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Stream the collapsed BUS and save its gene table",
            "doc": "Provide a prefix for .genes.txt even with --pipe. The binary BUS is available in capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a prefix for .genes.txt even with --pipe. The binary BUS is available in capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "collapsed"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "The prefix gains .bus and .genes.txt; with streaming output inspect the gene companion separately.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/collapse/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_collapse.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#clusterhist",
      "class": "CommandLineTool",
      "label": "Build per-gene UMI histograms by cell cluster",
      "doc": "Give a barcode-to-cluster assignment and matching gene/EC/name tables. Each cluster file contains per-gene histograms in genes.txt order; histogram position k counts UMIs observed k times (first column k=1). Use an existing directory ending in / for the illustrated layout.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "clusterhist"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the output prefix or directory for this operation's companion files.\nValue: A directory ending in / or a prefix to which genes.txt and cluster_hists/ are concatenated.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.\nExample: clusters/",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "genes",
          "label": "Transcript-to-gene map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--genemap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign transcript IDs to gene features.\nValue: Text rows with transcript name then gene name.\nIf omitted: This command requires the map with the same transcript names as its EC index.\nConditions: Names must agree with the transcript table from the same index.\nExample: genes.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemap",
            "short": "-g"
          }
        },
        {
          "id": "ecs",
          "label": "Equivalence-class table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ecmap",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Resolve each stored EC ID into its transcript indices.\nValue: Text rows of zero-based EC ID and comma-separated transcript indices.\nIf omitted: Required for map-dependent tasks; inspect can report basic BUS statistics without it.\nConditions: Use the index that produced the BUS.\nExample: matrix.ec",
          "taffish:cli": {
            "origin": "local",
            "long": "--ecmap",
            "short": "-e"
          }
        },
        {
          "id": "names",
          "label": "Transcript names in index order",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txnames",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Translate numeric transcript indices to original names.\nValue: One transcript name per line in index order.\nIf omitted: Required for transcript-dependent tasks.\nConditions: Line positions must match indices in the EC map.\nExample: transcripts.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txnames",
            "short": "-t"
          }
        },
        {
          "id": "clusters",
          "label": "Cell cluster assignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--clusterfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map cell barcodes to the cluster used for histogram grouping.\nValue: Two whitespace-separated fields per line: barcode and cluster name.\nIf omitted: Cluster histograms require assignments.\nConditions: Use names suitable for output file names and match barcodes in the BUS.\nExample: clusters.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--clusterfile",
            "short": "-c"
          }
        },
        {
          "id": "inputs",
          "label": "Input records",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: An ordered list of one or more binary BUS files.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Keep barcodes and UMIs grouped in the order required by this operation; each BUS header must agree with associated maps.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt",
              "*/*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The advertised --pipe does not replace the named cluster histogram files. Use a writable output prefix or directory."
        ],
        "missingOutputs": [
          "CWL collects the gene table and matching cluster text files up to two subdirectories below the working directory. Other suffixes, hidden or external paths require separate retrieval. Stderr is in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "clusters"
              },
              {
                "input": "inputs"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native clusterhist usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Build per-gene UMI histograms by cell cluster from named data",
            "doc": "Give a barcode-to-cluster assignment and matching gene/EC/name tables. Each cluster file contains per-gene histograms in genes.txt order; histogram position k counts UMIs observed k times (first column k=1). Use an existing directory ending in / for the illustrated layout. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "clusters"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "inputs"
              },
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "clusters"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a barcode-to-cluster assignment and matching gene/EC/name tables. Each cluster file contains per-gene histograms in genes.txt order; histogram position k counts UMIs observed k times (first column k=1). Use an existing directory ending in / for the illustrated layout. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "inputs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "panel.bus"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "clusters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "clusters/"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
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
                            "input": "inputs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "inputs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "clusters"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "inputs"
              }
            ],
            "common": [
              {
                "input": "genes"
              },
              {
                "input": "ecs"
              },
              {
                "input": "names"
              },
              {
                "input": "clusters"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "ecs"
                    },
                    "value": {
                      "class": "File",
                      "location": "matrix.ec"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "clusters"
                    },
                    "value": {
                      "class": "File",
                      "location": "clusters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "clusters/"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ecs"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "clusters"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "inputs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "With output prefix cluster/ the program writes cluster/genes.txt and cluster/cluster_hists/<cluster>.txt. Match histogram lines to genes.txt.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/clusterhist/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_clusterhist.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#extract",
      "class": "CommandLineTool",
      "label": "Recover original FASTQ reads selected by BUS flags",
      "doc": "Use a single BUS sorted by flags containing zero-based original read identifiers and the original FASTQs in run order. Select inclusion or exclusion. Supply the number of FASTQs per run explicitly. BUS generated without read-number flags cannot identify those source reads reliably.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "extract"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name a directory for this operation's result files.\nValue: A writable directory path. Its parent must exist.\nIf omitted: The named-output task requires this option.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.\nExample: reads-out",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "fastqs",
          "label": "Original FASTQ files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--fastq",
            "itemSeparator": ","
          },
          "doc": "Purpose: Recover the original source reads in the supplied order.\nValue: Ordered File list passed as one comma-separated argument; one item per FASTQ.\nIf omitted: No source sequences are available for extraction.\nConditions: Do not put commas in file names. Use transport-safe file paths without whitespace or shell punctuation for this list. Keep all files of each run together; supply --nFastqs.\nExample: reads.fastq",
          "taffish:cli": {
            "origin": "local",
            "long": "--fastq",
            "short": "-f"
          }
        },
        {
          "id": "n_fastqs",
          "label": "FASTQ files per run",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--nFastqs"
          },
          "doc": "Purpose: Interpret the source list as successive groups of this many files.\nValue: Positive integer count of FASTQs per run.\nIf omitted: Always specify this in the illustrated extraction tasks; the release does not establish a dependable omitted value.\nConditions: The total number of source files must fit complete run groups.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nFastqs",
            "short": "-N"
          }
        },
        {
          "id": "include",
          "label": "Keep BUS-selected reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--include"
          },
          "doc": "Purpose: Write reads whose original numbers occur in the BUS flags.\nValue: A switch taking no value.\nIf omitted: Inclusion is the default unless exclusion is selected.\nConditions: Use one selection policy. Use the full spelling.\nExample: Enable --include.",
          "taffish:cli": {
            "origin": "local",
            "long": "--include"
          }
        },
        {
          "id": "exclude",
          "label": "Keep unselected reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--exclude"
          },
          "doc": "Purpose: Write FASTQ reads whose original numbers are absent from the BUS flags.\nValue: A switch taking no value.\nIf omitted: Inclusion is used by default.\nConditions: Do not combine with explicit inclusion. Use the full spelling.\nExample: Enable --exclude.",
          "taffish:cli": {
            "origin": "local",
            "long": "--exclude"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: Sort by flag/read number and use the matching original source data.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
          "outputBinding": {
            "glob": [
              "*.fastq.gz",
              "*/*.fastq.gz"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The hidden --pipe does not supply FASTQ data on stdout. Use the numbered files in the named directory. The native comma-separated FASTQ list cannot represent commas in file paths.",
          "The native comma-separated FASTQ list assumes transport-safe paths without whitespace or shell punctuation; commas in paths cannot be represented."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "include"
              },
              {
                "input": "exclude"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-selection-policy",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "include"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "include"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Choose a single inclusion policy.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "exclude"
              },
              "value": true
            }
          },
          {
            "key": "run-width",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "n_fastqs"
              },
              "value": 0
            },
            "doc": "A complete group contains at least one FASTQ file.",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "n_fastqs"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native extract usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "include",
            "label": "Recover selected original reads",
            "doc": "Use original sequence files, run width and a flag-sorted BUS. Match output read names to the original FASTQ order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              },
              {
                "input": "include"
              },
              {
                "input": "exclude"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use original sequence files, run width and a flag-sorted BUS. Match output read names to the original FASTQ order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastqs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_fastqs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "reads-out"
                  }
                ]
              },
              {
                "key": "explicit",
                "doc": "Supply both mate FASTQs as an ordered pair and request inclusion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastqs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads-1.fastq"
                      },
                      {
                        "class": "File",
                        "location": "reads-2.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_fastqs"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "reads-out"
                  },
                  {
                    "ref": {
                      "input": "include"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-include",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fastqs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "fastqs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "n_fastqs"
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
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "exclude"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exclude"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "exclude",
            "label": "Write the complementary FASTQ set",
            "doc": "Exclude reads marked by BUS flags. Inspect the numbered compressed FASTQ files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              },
              {
                "input": "exclude"
              },
              {
                "input": "include"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              },
              {
                "input": "exclude"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Exclude reads marked by BUS flags. Inspect the numbered compressed FASTQ files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "fastqs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_fastqs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "reads-out"
                  },
                  {
                    "ref": {
                      "input": "exclude"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-exclude",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "fastqs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "fastqs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "n_fastqs"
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "exclude"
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
                              "input": "include"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "include"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              },
              {
                "input": "include"
              },
              {
                "input": "exclude"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "fastqs"
              },
              {
                "input": "n_fastqs"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUS stream to the isolated native command's stdin. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fastqs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "n_fastqs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "reads-out"
                  },
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "fastqs"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "fastqs"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "n_fastqs"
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "The directory contains numbered gzip FASTQ files, starting with 1.fastq.gz. The tested two-file run wrote separate 1.fastq.gz and 2.fastq.gz. Compare the FASTQ record names and mate order with the input.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/extract/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_extract.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#compress",
      "class": "CommandLineTool",
      "label": "Compress a sorted BUS to BUSZ",
      "doc": "Use one BUS sorted by barcode, UMI and EC. BUSZ retains the encoded records with lossless UMI handling. Round-trip the result with decompress and compare the decoded records. An optional BZI index is separate. Bare compress or --help displays usage; -h alone requests an argument in this release.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "compress"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.\nExample: panel.busz",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "block",
          "label": "Records per compression block",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--chunk-size"
          },
          "doc": "Purpose: Divide sorted BUS data into independently encoded blocks of this many rows.\nValue: Positive integer number of records.\nIf omitted: The native default is 100000.\nConditions: This tunes compression; it does not sort the input.\nExample: 128",
          "taffish:cli": {
            "origin": "local",
            "long": "--chunk-size",
            "short": "-N"
          }
        },
        {
          "id": "pfd",
          "label": "PFD block size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--pfd-size"
          },
          "doc": "Purpose: Set the codec's PFD block-size parameter for BUSZ encoding.\nValue: Positive block size in elements.\nIf omitted: The format implementation uses 512.\nConditions: Use a value appropriate for the encoder; the default is the verified starting point.\nExample: 512",
          "taffish:cli": {
            "origin": "local",
            "long": "--pfd-size",
            "short": "-P"
          }
        },
        {
          "id": "index",
          "label": "Write the BUSZ seek index",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--index"
          },
          "doc": "Purpose: Write a separate BZI index with the default index name.\nValue: A switch taking no value.\nIf omitted: No separate index is requested.\nConditions: Place other options before the positional input. A custom name may be supplied natively as --index=panel.idx.\nExample: Enable --index.",
          "taffish:cli": {
            "origin": "local",
            "long": "--index",
            "short": "-i"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the BUS records to process.\nValue: One binary BUS file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.bus."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
          "outputBinding": {
            "glob": [
              "*.busz",
              "*/*.busz",
              "*.idx",
              "*/*.idx"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite sorted binary BUS stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "--lossy-umi emits a notice and uses lossless compression. --index=NAME is available for custom index paths. The EC-matrix compression code is separate from BUSZ: on the two-class test, decompression reported unknown type and produced an empty requested EC file. No working EC round-trip is claimed."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "block"
              },
              {
                "input": "pfd"
              },
              {
                "input": "index"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native compress usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Compress a sorted BUS to BUSZ from named data",
            "doc": "Use one BUS sorted by barcode, UMI and EC. BUSZ retains the encoded records with lossless UMI handling. Round-trip the result with decompress and compare the decoded records. An optional BZI index is separate. Bare compress or --help displays usage; -h alone requests an argument in this release. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "block"
              },
              {
                "input": "pfd"
              },
              {
                "input": "index"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one BUS sorted by barcode, UMI and EC. BUSZ retains the encoded records with lossless UMI handling. Round-trip the result with decompress and compare the decoded records. An optional BZI index is separate. Bare compress or --help displays usage; -h alone requests an argument in this release. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "panel.busz"
                  }
                ]
              },
              {
                "key": "indexed",
                "doc": "Write a BZI index beside the compressed data using the native default index filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "panel.busz"
                  },
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "block"
                    },
                    "value": 128
                  },
                  {
                    "ref": {
                      "input": "pfd"
                    },
                    "value": 512
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite sorted binary BUS stream to the isolated native command's stdin. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite sorted binary BUS stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "block"
              },
              {
                "input": "pfd"
              },
              {
                "input": "index"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite sorted binary BUS stream to the isolated native command's stdin. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.bus from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "block"
              },
              {
                "input": "pfd"
              },
              {
                "input": "index"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.bus"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A binary BUSZ file or stdout and, if requested, a BZI index file. An already compressed input can be skipped with a diagnostic.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/compress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_compress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
      "id": "#decompress",
      "class": "CommandLineTool",
      "label": "Restore a BUS file from BUSZ",
      "doc": "Supply one compressed BUSZ. The inflate alias invokes the same implementation. An ordinary uncompressed BUS can be skipped, leaving an empty output despite exit zero. Verify the restored BUS header and record count.",
      "baseCommand": [
        "taf-bustools",
        "bustools",
        "decompress"
      ],
      "inputs": [
        {
          "id": "out",
          "label": "Output destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary result to the given path.\nValue: A writable file name in an existing parent directory.\nIf omitted: Use --pipe explicitly for stdout; otherwise a named output is required for this task.\nConditions: Choose a fresh destination. A failed validation can already have opened a path. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.\nExample: restored.bus",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "pipe",
          "label": "Write to standard output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--pipe"
          },
          "doc": "Purpose: Route the primary data to stdout.\nValue: A switch taking no value.\nIf omitted: Use the named result path, except inspect which defaults to its text report.\nConditions: Use one primary output destination in the illustrated tasks.\nExample: Enable --pipe.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pipe",
            "short": "-p"
          }
        },
        {
          "id": "input",
          "label": "Input records",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply sorted BUSZ input to restore.\nValue: One BUSZ file.\nIf omitted: Use the separately described finite stdin alternative when named inputs are omitted.\nConditions: See this entry's input format and ordering requirements.\nExample: Use panel.busz."
        },
        {
          "id": "stdin_marker",
          "label": "Read one finite stream",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path-or-stdin",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Make the native program read the caller-supplied stream.\nValue: Exactly one positional - token.\nIf omitted: Use the named input instead.\nConditions: Use the marker alone in place of all named record inputs. The caller must supply the bytes.\nExample: -"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The no-argument query prints help. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Files written by this operation",
          "doc": "A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
          "outputBinding": {
            "glob": [
              "*.bus",
              "*/*.bus"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Native positional - reads one finite binary BUSZ stream. Supply it from the calling environment."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The no-argument query prints help. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The no-argument help scenario gives the native usage, also available with -h or --help. Uncompressed input may produce a warning and empty output with status 0. The experimental compressed EC table did not round-trip in the release test."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt"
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
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "input"
              },
              {
                "input": "stdin_marker"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native decompress usage",
            "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
                "doc": "Leave all inputs unset. The exact native subcommand prints its own usage on stdout and exits zero.",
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
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Restore a BUS file from BUSZ from named data",
            "doc": "Supply one compressed BUSZ. The inflate alias invokes the same implementation. An ordinary uncompressed BUS can be skipped, leaving an empty output despite exit zero. Verify the restored BUS header and record count. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "out"
              },
              {
                "input": "pipe"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one compressed BUSZ. The inflate alias invokes the same implementation. An ordinary uncompressed BUS can be skipped, leaving an empty output despite exit zero. Verify the restored BUS header and record count. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.busz"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "restored.bus"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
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
                              "input": "pipe"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pipe"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifacts"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "from-stdin",
            "label": "Read a finite input stream",
            "doc": "Provide one finite binary BUSZ stream to the isolated native command's stdin. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies one finite binary BUSZ stream. The form documents the external stdin connection."
            },
            "inputs": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "stdin_marker"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one finite binary BUSZ stream to the isolated native command's stdin. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "panel.busz from the prepared input stream"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_marker"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-from-stdin",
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
                            "input": "stdin_marker"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "stdin_marker"
                          },
                          "value": "-"
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "to-stdout",
            "label": "Write native data to stdout",
            "doc": "Use a named input and stream the primary output to capture.stdout. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "pipe"
              },
              {
                "input": "out"
              },
              {
                "input": "stdin_marker"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "pipe"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a named input and stream the primary output to capture.stdout. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "panel.busz"
                    }
                  },
                  {
                    "ref": {
                      "input": "pipe"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-to-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pipe"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "stdin_marker"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The no-argument query prints help. A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Status, warnings and errors go to stderr. Some operations create or truncate outputs during option validation. Check the output content even after exit 0.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
            ]
          },
          {
            "key": "artifacts",
            "label": "Native output files",
            "doc": "A restored binary BUS stream or file. The tested BUSZ round-trip reproduced the original BUS bytes.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-help-03/decompress/stdout.txt",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_main.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/source/upstream-03/files/src/bustools_decompress.cpp",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/bustools/0.45.1-r1/rev-1/native-confirmations-02/result.json"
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
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately. The positional - reaches the release binary. The caller must connect a finite stream separately; the CWL example does not attach stdin."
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
