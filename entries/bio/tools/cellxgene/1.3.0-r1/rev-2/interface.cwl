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
  "taffish:entryBasis": "The tagged wrapper has three host operations. Its own service helper and the installed native group expose browser service startup and three registered subcommands. Optional libraries, model runners and utilities provided by the base image have separate ownership.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cellxgene",
    "name": "cellxgene",
    "version": "1.3.0-r1",
    "command": "taf-cellxgene"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Cellxgene task",
      "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries.",
      "baseCommand": [
        "taf-cellxgene",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries.",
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
          "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics go to stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Tagged launcher help, version or actual compile preview."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#service",
            "#native",
            "#launch",
            "#prepare",
            "#annotate"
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
            "label": "Choose a Cellxgene task",
            "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries.",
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
                "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries.",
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
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the wrapper usage and choose the managed browser service or the native launch, prepare and annotate tasks. Host version and compilation are separate queries.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics go to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/help/stdout"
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
      "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0.",
      "baseCommand": [
        "taf-cellxgene",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0.",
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
          "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics go to stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Tagged launcher help, version or actual compile preview."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/version/stdout"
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
            "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0.",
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
                "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0.",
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
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the wrapping package identity and release revision. The separate native version reports 1.3.0.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics go to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/version/stdout"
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
      "label": "Preview the generated launcher shell",
      "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments.",
      "baseCommand": [
        "taf-cellxgene",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments.",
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
          "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compiler diagnostics go to stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The default preview is bound here. Append a populated command in the terminal, e.g. --compile cellxgene prepare --help."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Tagged launcher help, version or actual compile preview."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/docker-default/stdout"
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
            "label": "Preview the generated launcher shell",
            "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments.",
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
                "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments.",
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
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Compile the default service launch and inspect its shell text. In a terminal, append a native invocation to --compile to preview it with arguments.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compiler diagnostics go to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/host-02/docker-default/stdout"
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
      "id": "#service",
      "class": "CommandLineTool",
      "label": "Start the managed browser service",
      "doc": "Open one local H5AD with the packaged helper. The unqualified wrapper form --dataset FILE selects the same helper. It starts the native viewer, waits for HTTP readiness, prints connection instructions and waits until stopped. The helper also accepts the optional routing words server, start and launch.",
      "baseCommand": [
        "taf-cellxgene",
        "cellxgene-service"
      ],
      "inputs": [
        {
          "id": "dataset",
          "label": "Dataset to view",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--dataset",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load one local AnnData file for the browser service.\nValue: An existing readable H5AD File, with unique identifiers and at least one supported embedding such as obsm['X_umap'].\nIf omitted: The helper reports that --dataset is required unless help or version was requested.\nConditions: Mount the staged file and its backing path for the native process. An embedding stored only as obsm['spatial'] was rejected in the release test.\nExample: Use small.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dataset"
          }
        },
        {
          "id": "port",
          "label": "Container listen port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--port"
          },
          "doc": "Purpose: Set the port on which the viewer listens inside the container.\nValue: An available TCP port, for example 5137.\nIf omitted: CELLXGENE_PORT supplies the initial value, otherwise 5005.\nConditions: When using the printed instructions, also set the displayed host port to match the actual mapping. The helper probes loopback on its selected port.\nExample: Set --port 5137.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "host_port",
          "label": "Port printed in the browser URL",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Change the local port shown in the URL and tunnel instructions.\nValue: The host-side port of the caller's actual mapping.\nIf omitted: The helper initializes this from CELLXGENE_HOST_PORT or the initial CELLXGENE_PORT (normally 5005) before parsing --port.\nConditions: Set up the actual mapping in the container backend. This value only changes the text.\nExample: Use --host-port 5141 when 5141 on the host maps to the selected listener.",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "host",
          "label": "Container bind address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the interface address for the native service.\nValue: An address available inside the container.\nIf omitted: Use CELLXGENE_HOST if set, otherwise 0.0.0.0.\nConditions: The readiness check uses 127.0.0.1 in the container. Binding only to another specific address can make that probe fail.\nExample: Use 127.0.0.1 for a check entirely inside the container.",
          "taffish:cli": {
            "origin": "local",
            "long": "--host"
          }
        },
        {
          "id": "log_file",
          "label": "Native launch log",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--log-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Redirect both native output streams to this file while the helper reports readiness separately.\nValue: A writable output path accessible to the service.\nIf omitted: Use CELLXGENE_LOG_FILE if set, otherwise /tmp/cellxgene-launch.log.\nConditions: The helper creates parent directories and truncates a reused path. Choose a mounted path to keep the log after container exit.\nExample: Use viewer.log in the job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-file"
          }
        },
        {
          "id": "timeout",
          "label": "Startup wait in seconds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Limit the helper's polling rounds for the initial HTTP response.\nValue: An integer count of one-second waits.\nIf omitted: Use CELLXGENE_STARTUP_TIMEOUT if set, otherwise 600.\nConditions: Zero skips the readiness loop and takes the timeout path. Startup failure prints the tail of the native log.\nExample: Use 60 for the small synthetic dataset.",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          }
        },
        {
          "id": "tail",
          "label": "Additional native launch words",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 157,
            "prefix": "--",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Pass additional arguments after the service separator to this App's own launch command.\nValue: One literal argv word per array element. Separate a flag and its value. Keep a title containing spaces in one element.\nIf omitted: Launch with the helper's own host, port and dataset.\nConditions: Do not add a second dataset. Paths inside these strings need separate mounts. Native launch help describes the options.\nExample: Use [\"--disable-diffexp\"] or [\"--title\", \"Small viewer\"]."
        },
        {
          "id": "version",
          "label": "Read helper and upstream versions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the helper version followed by the native cellxgene version.\nValue: A switch with no value.\nIf omitted: Do not request the version report.\nConditions: Use the explicit helper name to keep this request distinct from host --version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "help",
          "label": "Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the option reference for this particular entry and exit.\nValue: A switch with no value.\nIf omitted: Continue parsing the chosen task.\nConditions: No data is needed for help.\nExample: Enable --help.",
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
          "doc": "Startup state, URL instructions and query reports appear on stdout. The helper waits in the foreground after readiness.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "launch_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Persisted service logs",
          "doc": "Collect .log files written under the CWL working directory, including a chosen viewer.log.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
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
          "doc": "Startup state, URL instructions and query reports appear on stdout. The helper waits in the foreground after readiness."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing inputs, startup failures and timeouts are reported here. Native output is redirected to the launch log."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Two managed service sessions, data responses, native logs, startup diagnostics, SIGINT and SIGTERM on Linux ARM64 Docker."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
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
                "input": "dataset"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "host"
              },
              {
                "input": "log_file"
              },
              {
                "input": "timeout"
              },
              {
                "input": "tail"
              },
              {
                "input": "version"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "local-dataset",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "dataset"
              }
            },
            "doc": "The helper requires --dataset when starting a service.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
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
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "version"
                      },
                      "value": false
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
            "label": "Read this command's options",
            "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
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
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Identify the helper and viewer",
            "doc": "Use the explicit helper's version query. It prints both components to stdout.",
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
                "doc": "Use the explicit helper's version query. It prints both components to stdout.",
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
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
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
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "start",
            "label": "Serve a local H5AD",
            "doc": "Supply a prepared H5AD with a supported embedding. For a browser outside Docker or Podman, arrange a loopback host port mapping and mount the dataset. Use the chosen mapping to open the viewer and stop the foreground process when finished.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "host"
              },
              {
                "input": "log_file"
              },
              {
                "input": "timeout"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "dataset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a prepared H5AD with a supported embedding. For a browser outside Docker or Podman, arrange a loopback host port mapping and mount the dataset. Use the chosen mapping to open the viewer and stop the foreground process when finished.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  }
                ]
              },
              {
                "key": "ports",
                "doc": "Listen on 5137 inside the container and print host port 5141. Publish the backend port on host loopback as 127.0.0.1:5141:5137 and read viewer.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 5137
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 5141
                  },
                  {
                    "ref": {
                      "input": "host"
                    },
                    "value": "0.0.0.0"
                  },
                  {
                    "ref": {
                      "input": "log_file"
                    },
                    "value": "viewer.log"
                  },
                  {
                    "ref": {
                      "input": "timeout"
                    },
                    "value": 60
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-start",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "browser",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "forward",
            "label": "Pass options to this viewer",
            "doc": "Supply the dataset and individual native launch words. The single helper separator precedes the complete list. Extra native options reach this same Cellxgene viewer.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dataset"
              },
              {
                "input": "tail"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "dataset"
              },
              {
                "input": "tail"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the dataset and individual native launch words. The single helper separator precedes the complete list. Extra native options reach this same Cellxgene viewer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "tail"
                    },
                    "value": [
                      "--disable-diffexp"
                    ]
                  }
                ]
              },
              {
                "key": "title",
                "doc": "Set one title containing a space and disable cell-label editing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dataset"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "tail"
                    },
                    "value": [
                      "--title",
                      "Small viewer",
                      "--disable-annotations"
                    ]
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "version"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "version"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dataset"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tail"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "tail"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "browser",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Startup state, URL instructions and query reports appear on stdout. The helper waits in the foreground after readiness.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing inputs, startup failures and timeouts are reported here. Native output is redirected to the launch log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "browser",
            "label": "Viewer session",
            "doc": "The helper tests HTTP on the container port. Map the intended host port separately. Read schema and actual data responses for the dataset, and inspect the native log on startup failure. Stop with Ctrl-C.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Native launch log",
            "doc": "Combined native stdout and stderr go to --log-file or /tmp/cellxgene-launch.log. A reused path is truncated.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docker/cellxgene-service",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json"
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
      "id": "#native",
      "class": "CommandLineTool",
      "label": "Look up native commands and version",
      "doc": "The native group registers launch, prepare and annotate. Root options precede the subcommand. The default upgrade check can print a connection diagnostic offline and still enter the command.",
      "baseCommand": [
        "taf-cellxgene",
        "cellxgene"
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
          "doc": "Purpose: Print the option reference for this particular entry and exit.\nValue: A switch with no value.\nIf omitted: Continue parsing the chosen task.\nConditions: No data is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the installed native version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream CELLxGENE version to stdout and exit.\nValue: A switch with no value.\nIf omitted: Continue to the command menu or the selected subcommand.\nConditions: The package revision is available from the host version query.\nExample: Enable --version to see 1.3.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "upgrade",
          "label": "Check for upstream releases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--upgrade-check"
          },
          "doc": "Purpose: Request the native startup check before a subcommand.\nValue: A switch with no value.\nIf omitted: The native default is to check when entering a subcommand.\nConditions: The check requires network access. The offline diagnostic can be followed by a successful subcommand.\nExample: Enable --upgrade-check before prepare --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--upgrade-check"
          }
        },
        {
          "id": "no_upgrade",
          "label": "Skip the native upgrade check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-upgrade-check"
          },
          "doc": "Purpose: Enter a subcommand without querying the upstream release service.\nValue: A switch with no value.\nIf omitted: The native group normally checks for updates.\nConditions: Place it before the subcommand. It is separate from installing or updating the TAFFISH package.\nExample: Enable --no-upgrade-check before launch --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-upgrade-check"
          }
        },
        {
          "id": "child",
          "label": "Native command to look up",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "launch",
                "prepare",
                "annotate"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5
          },
          "doc": "Purpose: Select the CELLxGENE task whose own help will be printed.\nValue: launch serves the viewer, prepare computes layouts and annotate delegates model prediction.\nIf omitted: Use root help or version directly. A bare native group prints usage and exits with status 2 in the pinned Click runtime.\nConditions: Use child help for this lookup. Choose the corresponding task form to supply its data.\nExample: Select prepare."
        },
        {
          "id": "child_help",
          "label": "Read the selected subcommand's options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--help"
          },
          "doc": "Purpose: Pass the help switch after the chosen command.\nValue: A switch with no value.\nIf omitted: Without child help the native parser attempts to enter the selected task.\nConditions: Choose one of launch, prepare or annotate first.\nExample: Read the options for prepare with prepare --help.",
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
          "doc": "Native help, version and some upgrade diagnostics appear on stdout.",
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
          "doc": "Native help, version and some upgrade diagnostics appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Click usage errors and some upgrade announcements use stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Installed console printed its own version."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-version/stdout"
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
                "input": "upgrade"
              },
              {
                "input": "no_upgrade"
              },
              {
                "input": "child"
              },
              {
                "input": "child_help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "upgrade-or-no_upgrade",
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
                          "input": "upgrade"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "upgrade"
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
                          "input": "no_upgrade"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_upgrade"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's options",
            "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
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
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
            ]
          },
          {
            "key": "version",
            "label": "Read the native version",
            "doc": "Ask for the installed upstream version without a dataset or model.",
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
                "doc": "Ask for the installed upstream version without a dataset or model.",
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
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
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
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
            ]
          },
          {
            "key": "child-help",
            "label": "Read a native subcommand's help",
            "doc": "Select a native subcommand and place its help flag after the command. Place the update policy before it.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "child"
              },
              {
                "input": "child_help"
              },
              {
                "input": "no_upgrade"
              },
              {
                "input": "upgrade"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [
              {
                "input": "child"
              },
              {
                "input": "child_help"
              },
              {
                "input": "no_upgrade"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a native subcommand and place its help flag after the command. Place the update policy before it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "child"
                    },
                    "value": "prepare"
                  },
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_upgrade"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "launch",
                "doc": "Read the viewer options with the default startup policy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "child"
                    },
                    "value": "launch"
                  },
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "annotate",
                "doc": "Read annotation options with the upgrade check explicitly enabled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "upgrade"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "child"
                    },
                    "value": "annotate"
                  },
                  {
                    "ref": {
                      "input": "child_help"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-child-help",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "child"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "child_help"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "child_help"
                          },
                          "value": true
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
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
                              "input": "version"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "version"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help, version and some upgrade diagnostics appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Click usage errors and some upgrade announcements use stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/cli.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/native-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/upgrade.py"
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
      "id": "#launch",
      "class": "CommandLineTool",
      "label": "Serve a dataset with the native viewer",
      "doc": "Open a local or accessible remote dataset, or read its data path from YAML. To suppress the native upgrade check manually, put --no-upgrade-check before launch. The process stays in the foreground and prints its viewer URL.",
      "baseCommand": [
        "taf-cellxgene",
        "cellxgene",
        "launch"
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
          "doc": "Purpose: Print the option reference for this particular entry and exit.\nValue: A switch with no value.\nIf omitted: Continue parsing the chosen task.\nConditions: No data is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "file",
          "label": "Local viewer input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 152,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a locally accessible AnnData dataset.\nValue: An H5AD File with a supported layout and unique observation and feature identifiers.\nIf omitted: Use the configured data path when the YAML specifies it.\nConditions: Choose one positional source. See schema and layout responses for the exposed dimensions and normalized coordinates.\nExample: Use small.h5ad."
        },
        {
          "id": "uri",
          "label": "Remote viewer input",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 153,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a dataset URI directly to the native loader.\nValue: An accessible dataset URL supported by this release's storage backend.\nIf omitted: Use the local positional file or configured data path.\nConditions: Remote access, authorization and any required writable temporary space belong to the caller. Offline execution was verified with local files.\nExample: Example shape: https://example.org/data/small.h5ad."
        },
        {
          "id": "about",
          "label": "Dataset information link",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--about",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the link shown for additional information about the dataset.\nValue: An absolute URL including its scheme and host.\nIf omitted: Keep the YAML value or omit the dataset link.\nConditions: The setting labels a link. The expression dataset is supplied independently.\nExample: Use https://example.org/study.",
          "taffish:cli": {
            "origin": "local",
            "long": "--about"
          }
        },
        {
          "id": "annotations_file",
          "label": "Editable labels CSV",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--annotations-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Initialize user labels from a fixed CSV and write subsequent edits to that location.\nValue: A path to the writable labels CSV visible inside the viewer session.\nIf omitted: Use the configured annotations location or the viewer's default collection.\nConditions: An explicit data directory conflicts with a fixed file when local CSV annotations are active. A populated label file must match the dataset. Preserve a copy before editing.\nExample: Use labels.csv in a writable job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--annotations-file"
          }
        },
        {
          "id": "backed",
          "label": "File-backed AnnData access",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--backed"
          },
          "doc": "Purpose: Initially open the H5AD expression matrix in read-only backed mode.\nValue: A switch with no value.\nIf omitted: Normally load AnnData in memory.\nConditions: With automatic distribution selection the pinned adaptor can load backed data into memory when the estimate is requested. Choose normal or count if a matching known distribution is available.\nExample: Enable --backed for a large local file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--backed",
            "short": "-b"
          }
        },
        {
          "id": "config_file",
          "label": "Viewer configuration YAML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--config-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load configuration before applying command-line changes.\nValue: A readable YAML File with server and dataset settings.\nIf omitted: Use the built-in configuration.\nConditions: Relative dataset or annotation paths in the YAML must resolve in the running container. The launcher overlays differences from built-in defaults, so explicitly giving a built-in default does not necessarily reset a YAML override.\nExample: Use viewer.yaml that names the mounted H5AD.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config-file",
            "short": "-c"
          }
        },
        {
          "id": "debug",
          "label": "Developer diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable debug mode for the local viewer process.\nValue: A switch with no value.\nIf omitted: Use normal server mode unless configured otherwise.\nConditions: The server disables its interactive debugger and reloader in this launch path. Use on a local test session.\nExample: Enable --debug for a local test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          }
        },
        {
          "id": "diffexp_lfc_cutoff",
          "label": "Differential-expression effect cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--diffexp-lfc-cutoff"
          },
          "doc": "Purpose: Set the minimum log fold-change cutoff used for on-demand differential expression.\nValue: A floating-point threshold in the tool's log fold-change units.\nIf omitted: The built-in cutoff is 0.01.\nConditions: Relevant when differential expression is enabled. Inspect the actual returned comparison rather than inferring changes from this setting alone.\nExample: Set --diffexp-lfc-cutoff 0.1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diffexp-lfc-cutoff",
            "short": "-de"
          }
        },
        {
          "id": "disable_annotations",
          "label": "Disable cell annotation edits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--disable-annotations"
          },
          "doc": "Purpose: Turn off interactive editing of observation labels.\nValue: A switch with no value.\nIf omitted: The default viewer allows user annotations.\nConditions: Existing source observation metadata remains visible. Inspect config.parameters.annotations for the edit capability.\nExample: Enable --disable-annotations for a read-only label session.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-annotations"
          }
        },
        {
          "id": "disable_custom_colors",
          "label": "Use viewer category colors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--disable-custom-colors"
          },
          "doc": "Purpose: Skip custom categorical colors supplied in the dataset.\nValue: A switch with no value.\nIf omitted: Allow compatible color definitions from the dataset.\nConditions: Changes presentation of categorical labels. It does not change their stored values.\nExample: Enable --disable-custom-colors.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-custom-colors"
          }
        },
        {
          "id": "disable_diffexp",
          "label": "Disable on-demand comparisons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--disable-diffexp"
          },
          "doc": "Purpose: Turn off the differential-expression feature for the session.\nValue: A switch with no value.\nIf omitted: Differential expression is enabled unless disabled by configuration.\nConditions: The viewer can still serve embeddings and annotations. The config response records disable-diffexp.\nExample: Enable --disable-diffexp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-diffexp"
          }
        },
        {
          "id": "disable_gene_sets_save",
          "label": "Disable saving gene sets",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--disable-gene-sets-save"
          },
          "doc": "Purpose: Prevent interactive gene set edits from being persisted by this server.\nValue: A switch with no value.\nIf omitted: Allow saving when the configured storage supports it.\nConditions: Users can change gene sets in the session and lose those changes on refresh.\nExample: Enable --disable-gene-sets-save.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-gene-sets-save"
          }
        },
        {
          "id": "dump_default_config",
          "label": "Print default viewer YAML",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--dump-default-config"
          },
          "doc": "Purpose: Write the built-in configuration and exit before loading a dataset.\nValue: A switch with no value.\nIf omitted: Start the viewer using the selected data and settings.\nConditions: No data file is needed for this query. The printed YAML is the default template.\nExample: Enable --dump-default-config.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dump-default-config"
          }
        },
        {
          "id": "embedding",
          "label": "Visible embedding",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--embedding",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request a named layout from the dataset.\nValue: One layout name without its X_ prefix.\nIf omitted: With no selections the adaptor discovers eligible layouts.\nConditions: Repeat --embedding separately for each name. Verify the layout list in the server schema.\nExample: Use umap for obsm['X_umap'].",
          "taffish:cli": {
            "origin": "local",
            "long": "--embedding",
            "short": "-e"
          }
        },
        {
          "id": "embedding2",
          "label": "Second visible embedding",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--embedding",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Add another named layout to the displayed set.\nValue: One more layout name from this dataset.\nIf omitted: Keep the other requested layout choices.\nConditions: This form binds two occurrences. Additional names can be supplied by repeating -e in the terminal.\nExample: Use alt as a second selection in small.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--embedding",
            "short": "-e"
          }
        },
        {
          "id": "gene_sets_file",
          "label": "Editable gene sets CSV",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--gene-sets-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Initialize and persist user gene sets at this path.\nValue: A writable CSV path understood by the viewer.\nIf omitted: Use the configured storage or default collection.\nConditions: An explicit user data directory conflicts with a fixed file when local CSV annotations are active. Inspect the actual CSV after saving.\nExample: Use sets.csv in a writable job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-sets-file"
          }
        },
        {
          "id": "host",
          "label": "Native listen address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the address on which Flask serves the viewer.\nValue: An address resolvable inside the execution environment.\nIf omitted: The built-in native address is localhost.\nConditions: Backend port mapping and any remote tunnel are configured outside this argument.\nExample: Use 127.0.0.1 for loopback.",
          "taffish:cli": {
            "origin": "local",
            "long": "--host"
          }
        },
        {
          "id": "max_category_items",
          "label": "Category display limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--max-category-items"
          },
          "doc": "Purpose: Set the maximum distinct values displayed as a category.\nValue: An integer count of values.\nIf omitted: The built-in limit is 1000.\nConditions: This is a presentation limit. Read the original obs column for all labels.\nExample: Set --max-category-items 50.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-category-items"
          }
        },
        {
          "id": "obs_names",
          "label": "Observation identifier column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--obs-names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Expose values from a selected observation annotation as identifiers.\nValue: An existing obs column with unique values.\nIf omitted: Use the observation index and generate an exposed column name when needed.\nConditions: Labels and edits must line up with the selected identifiers.\nExample: Use sample_id for a prepared file that has this unique column.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obs-names",
            "short": "-obs"
          }
        },
        {
          "id": "open_browser",
          "label": "Open a browser on startup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--open"
          },
          "doc": "Purpose: Ask the native process to open the session URL automatically.\nValue: A switch with no value.\nIf omitted: The native application normally prints the URL without opening it.\nConditions: Browser availability inside the execution environment determines whether a window opens. The default helper instead prints connection instructions.\nExample: Enable --open in a desktop-capable environment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--open",
            "short": "-o"
          }
        },
        {
          "id": "port",
          "label": "Native listen port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the native viewer's listening port.\nValue: An available TCP port.\nIf omitted: The native server searches from CXG_SERVER_PORT or normally 5005 when no fixed port is supplied.\nConditions: If a requested nonzero port is occupied or invalid, startup can fail. This does not create a host mapping.\nExample: Set --port 5137.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          }
        },
        {
          "id": "title",
          "label": "Displayed dataset title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the dataset display name.\nValue: One text value. Spaces belong in one argument.\nIf omitted: Normally derive the name from the data path, or use the YAML value.\nConditions: It changes the browser label and config displayNames.dataset, leaving the observations intact.\nExample: Use Small viewer.",
          "taffish:cli": {
            "origin": "local",
            "long": "--title",
            "short": "-t"
          }
        },
        {
          "id": "user_generated_data_dir",
          "label": "Directory for saved edits",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--user-generated-data-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory for annotation and gene set collections named in the viewer.\nValue: A writable directory path. A missing local directory can be created if its parent exists.\nIf omitted: Use the native collection defaults or configuration.\nConditions: For active local CSV annotations choose this route or fixed CSV paths. The release also accepts --annotations-dir.\nExample: Use saved-edits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--user-generated-data-dir"
          }
        },
        {
          "id": "var_names",
          "label": "Feature identifier column",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--var-names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Expose values from a selected feature annotation as feature identifiers.\nValue: An existing var column with unique values.\nIf omitted: Use the feature index and expose it under a generated column when needed.\nConditions: The chosen column must identify each feature for lookup.\nExample: Use symbol in an H5AD with a unique symbol column.",
          "taffish:cli": {
            "origin": "local",
            "long": "--var-names",
            "short": "-var"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose server output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Include ordinary warnings and request logging during the native session.\nValue: A switch with no value.\nIf omitted: The launcher normally reduces request logging and redirects later stdout.\nConditions: The service helper captures native output in its own launch log.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "x_approximate_distribution",
          "label": "Expression distribution assumption",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "auto",
                "normal",
                "count"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--X-approximate-distribution"
          },
          "doc": "Purpose: Tell the viewer how to interpret X for the dataset's approximate distribution.\nValue: auto estimates from values, normal declares a continuous normal-like scale, count declares count-like values.\nIf omitted: The built-in mode is auto.\nConditions: For backed AnnData, the automatic estimate can load the matrix into memory on demand. This release's adaptor implements that deferred path.\nExample: Choose count for a verified count matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--X-approximate-distribution"
          }
        },
        {
          "id": "script",
          "label": "Project-owned browser asset",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--scripts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include a trusted display asset in the viewer HTML after the native confirmation.\nValue: One script source string, such as a site-provided path. Repeat -s to name additional assets manually.\nIf omitted: No additional asset is included by this option.\nConditions: Use a trusted local display asset. The launcher requires operator confirmation via stdin. Noninteractive runs can abort before startup.\nExample: Use /static/team-display.js in an interactive session that provides this asset.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scripts",
            "short": "-s"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Startup messages, the URL and the default YAML query appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "No matrix is read from stdin. Native --scripts asks the terminal operator for confirmation before starting the server."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Startup messages, the URL and the default YAML query appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Server diagnostics, Click errors and library warnings can appear on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Two occurrences of --embedding and one occurrence of --scripts are bound. Repeat the relevant option in a terminal for more values. Global upgrade flags are available before launch in the terminal."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Two direct native server sessions and four decoded HTTP datasets including the managed sessions."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json"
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
                "input": "file"
              },
              {
                "input": "uri"
              },
              {
                "input": "about"
              },
              {
                "input": "annotations_file"
              },
              {
                "input": "backed"
              },
              {
                "input": "config_file"
              },
              {
                "input": "debug"
              },
              {
                "input": "diffexp_lfc_cutoff"
              },
              {
                "input": "disable_annotations"
              },
              {
                "input": "disable_custom_colors"
              },
              {
                "input": "disable_diffexp"
              },
              {
                "input": "disable_gene_sets_save"
              },
              {
                "input": "dump_default_config"
              },
              {
                "input": "embedding"
              },
              {
                "input": "embedding2"
              },
              {
                "input": "gene_sets_file"
              },
              {
                "input": "host"
              },
              {
                "input": "max_category_items"
              },
              {
                "input": "obs_names"
              },
              {
                "input": "open_browser"
              },
              {
                "input": "port"
              },
              {
                "input": "title"
              },
              {
                "input": "user_generated_data_dir"
              },
              {
                "input": "var_names"
              },
              {
                "input": "verbose"
              },
              {
                "input": "x_approximate_distribution"
              },
              {
                "input": "script"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "file-or-uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "uri"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "dataset-or-config",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "uri"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "config_file"
                  }
                }
              ]
            },
            "doc": "Starting the native viewer needs a positional dataset or a configuration that supplies a data path.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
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
                          "input": "dump_default_config"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dump_default_config"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "directory-or-annotations_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "user_generated_data_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "annotations_file"
                    }
                  }
                ]
              }
            },
            "doc": "The native CSV configuration rejects a directory together with a fixed CSV.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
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
                          "input": "dump_default_config"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dump_default_config"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "directory-or-gene_sets_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "user_generated_data_dir"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "gene_sets_file"
                    }
                  }
                ]
              }
            },
            "doc": "The native CSV configuration rejects a directory together with a fixed CSV.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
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
                          "input": "dump_default_config"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dump_default_config"
                      },
                      "value": false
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
            "label": "Read this command's options",
            "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "defaults",
            "label": "Export the default YAML",
            "doc": "Print the built-in configuration and exit without a dataset.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "dump_default_config"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the built-in configuration and exit without a dataset.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dump_default_config"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-defaults",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dump_default_config"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dump_default_config"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "local",
            "label": "View a local embedding",
            "doc": "Supply a prepared H5AD with an X_ layout. Open the announced URL with the appropriate backend mapping. Read the layout service for display coordinates and the original H5AD for source coordinates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "file"
              },
              {
                "input": "host"
              },
              {
                "input": "port"
              },
              {
                "input": "embedding"
              },
              {
                "input": "embedding2"
              },
              {
                "input": "title"
              },
              {
                "input": "disable_annotations"
              },
              {
                "input": "disable_diffexp"
              },
              {
                "input": "disable_custom_colors"
              },
              {
                "input": "disable_gene_sets_save"
              },
              {
                "input": "backed"
              },
              {
                "input": "x_approximate_distribution"
              },
              {
                "input": "verbose"
              },
              {
                "input": "about"
              },
              {
                "input": "max_category_items"
              },
              {
                "input": "diffexp_lfc_cutoff"
              },
              {
                "input": "obs_names"
              },
              {
                "input": "var_names"
              },
              {
                "input": "debug"
              },
              {
                "input": "open_browser"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a prepared H5AD with an X_ layout. Open the announced URL with the appropriate backend mapping. Read the layout service for display coordinates and the original H5AD for source coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  }
                ]
              },
              {
                "key": "named-layouts",
                "doc": "Display both known layouts with a custom title on internal loopback.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "host"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 5137
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  },
                  {
                    "ref": {
                      "input": "embedding2"
                    },
                    "value": "alt"
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Small viewer"
                  }
                ]
              },
              {
                "key": "read-only",
                "doc": "Disable label edits, on-demand comparisons, custom colors and gene-set saving.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "disable_annotations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_diffexp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_custom_colors"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "disable_gene_sets_save"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "backed",
                "doc": "Open backed with an explicitly known count distribution and retain verbose server messages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "backed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "x_approximate_distribution"
                    },
                    "value": "count"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "presentation",
                "doc": "Set a study link, category limit and log fold-change cutoff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "about"
                    },
                    "value": "https://example.org/study"
                  },
                  {
                    "ref": {
                      "input": "max_category_items"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "diffexp_lfc_cutoff"
                    },
                    "value": 0.1
                  }
                ]
              },
              {
                "key": "axes",
                "doc": "Use an H5AD prepared with the unique sample_id and symbol columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "with-qc.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "obs_names"
                    },
                    "value": "sample_id"
                  },
                  {
                    "ref": {
                      "input": "var_names"
                    },
                    "value": "symbol"
                  }
                ]
              },
              {
                "key": "desktop",
                "doc": "Ask an available desktop browser to open this local debugging session.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "open_browser"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-local",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "config",
            "label": "Use a dataset and settings from YAML",
            "doc": "A readable YAML file supplies server.single_dataset.datapath pointing to a container-visible H5AD. The CLI applies differences from built-in defaults after YAML.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "config_file"
              },
              {
                "input": "file"
              },
              {
                "input": "title"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "config_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A readable YAML file supplies server.single_dataset.datapath pointing to a container-visible H5AD. The CLI applies differences from built-in defaults after YAML.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "config_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "viewer.yaml"
                    }
                  }
                ]
              },
              {
                "key": "override",
                "doc": "Override the configured dataset with a positional H5AD and a different title.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "config_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "viewer.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Run two"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-config",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "config_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "remote",
            "label": "Use a remotely accessible dataset",
            "doc": "Supply a supported dataset URL and any externally configured access it needs. The remote fetch requires a reachable service. Local synthetic data was used for execution checks.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "uri"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "uri"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a supported dataset URL and any externally configured access it needs. The remote fetch requires a reachable service. Local synthetic data was used for execution checks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "uri"
                    },
                    "value": "https://example.org/data/small.h5ad"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "uri"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "collection",
            "label": "Choose storage for viewer edits",
            "doc": "Supply a writable directory in a visible parent. Inspect label and gene-set files after saving in the browser.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "file"
              },
              {
                "input": "user_generated_data_dir"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "file"
              },
              {
                "input": "user_generated_data_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a writable directory in a visible parent. Inspect label and gene-set files after saving in the browser.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "user_generated_data_dir"
                    },
                    "value": "edits"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-collection",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "user_generated_data_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "edits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "fixed-csv",
            "label": "Choose a fixed CSV for edits",
            "doc": "Use writable CSV paths matching this dataset. A new local path or valid existing CSV must be accessible to the viewer; the UI can change these files in place.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "file"
              },
              {
                "input": "annotations_file"
              },
              {
                "input": "gene_sets_file"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "file"
              },
              {
                "input": "annotations_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use writable CSV paths matching this dataset. A new local path or valid existing CSV must be accessible to the viewer; the UI can change these files in place.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations_file"
                    },
                    "value": "labels.csv"
                  }
                ]
              },
              {
                "key": "gene-sets",
                "doc": "Use a fixed writable gene-set CSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene_sets_file"
                    },
                    "value": "sets.csv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fixed-csv",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "file"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "annotations_file"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "gene_sets_file"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "edits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "local-asset",
            "label": "Confirm a trusted local display asset",
            "doc": "Use a deployed local display asset and confirm the request at the terminal. Rejecting it aborts this launch before the server starts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Use a terminal to review the native confirmation before the viewer starts. This form records the command and the interactive prerequisite."
            },
            "inputs": [
              {
                "input": "file"
              },
              {
                "input": "script"
              },
              {
                "input": "help"
              },
              {
                "input": "dump_default_config"
              }
            ],
            "common": [
              {
                "input": "file"
              },
              {
                "input": "script"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a deployed local display asset and confirm the request at the terminal. Rejecting it aborts this launch before the server starts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Operator at the local terminal answers the native confirmation for their own trusted asset."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "file"
                    },
                    "value": {
                      "class": "File",
                      "location": "small.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "script"
                    },
                    "value": "/static/team-display.js"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-local-asset",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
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
                                  "input": "help"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "help"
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
                                  "input": "dump_default_config"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dump_default_config"
                              },
                              "value": false
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "file"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Startup messages, the URL and the default YAML query appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Server diagnostics, Click errors and library warnings can appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "viewer",
            "label": "Browser and dataset responses",
            "doc": "A running viewer returns an HTML page, schema and data. The schema gives dimensions and available layouts. The layout response contains centered, equally scaled display coordinates. Read obsm['X_umap'] from the input H5AD for original coordinates. Read the observation column or annotation response for cell-by-cell labels.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "edits",
            "label": "Saved changes",
            "doc": "When enabled, explicit label or gene-set CSVs may be modified in place. Directory mode creates files according to the collection selected in the UI. Inspect the actual writable mounted paths after saving.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/launch.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/config/dataset_config.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/data_anndata/anndata_adaptor.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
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
      "id": "#prepare",
      "class": "CommandLineTool",
      "label": "Prepare an expression matrix and compute layouts",
      "doc": "Read AnnData, a 10x directory, or Loom with its optional reader. The native pipeline computes QC when enabled, preprocesses, fits PCA, constructs a neighbor graph and Louvain groups, and computes selected layouts. Supply --output to retain the H5AD.",
      "baseCommand": [
        "taf-cellxgene",
        "cellxgene",
        "prepare"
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
          "doc": "Purpose: Print the option reference for this particular entry and exit.\nValue: A switch with no value.\nIf omitted: Continue parsing the chosen task.\nConditions: No data is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "h5ad",
          "label": "AnnData input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 152,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an existing H5AD for preprocessing.\nValue: A readable H5AD File with cells as observations and features as variables.\nIf omitted: Supply a Loom file or a 10x directory instead, or request help.\nConditions: Use a matrix large enough for the selected QC ranks, filtering, PCA and embeddings.\nExample: Use counts.h5ad, an 80 by 520 fixture."
        },
        {
          "id": "loom",
          "label": "Loom input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 153,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a Loom matrix through the Scanpy Loom reader.\nValue: A Loom File with the extension .loom and compatible cells and features.\nIf omitted: Choose another supported input or request help.\nConditions: The fixed ARM64 image lacks loompy. This route currently exits before generating an H5AD on that image.\nExample: Use counts.loom to reproduce the missing reader diagnostic."
        },
        {
          "id": "tenx",
          "label": "10x Matrix Market directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 154,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read cells and features from the 10x directory through Scanpy.\nValue: A Directory containing the matrix, barcodes and matching feature records. The test fixture uses matrix.mtx, genes.tsv and barcodes.tsv.\nIf omitted: Supply an H5AD or Loom File instead, or request help.\nConditions: Stage the directory as a unit. Barcode order and feature rows must correspond to the matrix axes.\nExample: Use the tenx directory."
        },
        {
          "id": "embedding",
          "label": "Layout algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "umap",
                "tsne"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--embedding"
          },
          "doc": "Purpose: Select a layout to compute and store in obsm.\nValue: umap computes X_umap, tsne computes X_tsne.\nIf omitted: Both algorithms are selected by default.\nConditions: Each occurrence selects one algorithm. The implementation tests membership and runs UMAP before t-SNE when both are selected.\nExample: Select umap.",
          "taffish:cli": {
            "origin": "local",
            "long": "--embedding",
            "short": "-e"
          }
        },
        {
          "id": "embedding2",
          "label": "Additional layout algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "umap",
                "tsne"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--embedding"
          },
          "doc": "Purpose: Request the other layout in the same preprocessing run.\nValue: One additional umap or tsne value, passed with a separate --embedding.\nIf omitted: Keep the first choice or the implicit pair if neither is given.\nConditions: Two distinct choices cover both algorithms. Repeating one algorithm does not produce a second layout.\nExample: Select tsne after umap.",
          "taffish:cli": {
            "origin": "local",
            "long": "--embedding",
            "short": "-e"
          }
        },
        {
          "id": "recipe",
          "label": "Preprocessing recipe",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "seurat",
                "zheng17"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--recipe"
          },
          "doc": "Purpose: Select the transformations before PCA, graph construction and clustering.\nValue: none uses the release's basic filter and scale steps. seurat and zheng17 call the corresponding Scanpy recipes.\nIf omitted: The built-in choice is none.\nConditions: With --sparse only none is accepted. The basic path filters observations with fewer than five detected genes and genes seen in fewer than 25 cells. Seurat needs sufficient variation for PCA. The fixed Zheng17 path attempted feature index 999 on the 520-feature fixture.\nExample: Select none for the sparse fixture or seurat for recipe-counts.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recipe",
            "short": "-r"
          }
        },
        {
          "id": "output",
          "label": "Prepared H5AD path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the processed AnnData, including computed layouts, to a chosen file.\nValue: A writable output path with an existing parent. Use .h5ad for the H5AD collector.\nIf omitted: The command still computes its results and prints a warning that no file will be saved.\nConditions: An existing regular file requires --overwrite. Use a separate writable output to retain the original matrix.\nExample: Use prepared.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "plotting",
          "label": "Write layout figures",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--plotting"
          },
          "doc": "Purpose: Create layout plots colored by the computed Louvain grouping.\nValue: A switch with no value.\nIf omitted: Skip the plotted figures.\nConditions: With both embeddings, the pinned image wrote figures/umap_louvain.pdf and figures/tsne_louvain.pdf. Independent of saving the H5AD.\nExample: Enable --plotting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotting",
            "short": "-p"
          }
        },
        {
          "id": "sparse",
          "label": "Preserve sparse processing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--sparse"
          },
          "doc": "Purpose: Convert dense X to CSC when necessary, scale without centering and use the sparse PCA path.\nValue: A switch with no value.\nIf omitted: Use the ordinary scaling and PCA path.\nConditions: Requires recipe none or its native default. Check the stored X representation in the output.\nExample: Enable --sparse.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sparse"
          }
        },
        {
          "id": "overwrite",
          "label": "Allow replacing the output H5AD",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Permit replacement of an existing output file.\nValue: A switch with no value.\nIf omitted: Reject an existing regular output file.\nConditions: Applies to the selected output path. Keep a separate original if the name is reused.\nExample: Enable --overwrite only for the intended output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite"
          }
        },
        {
          "id": "set_obs_names",
          "label": "Observation index source",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--set-obs-names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Take observation names from a selected obs column before preprocessing.\nValue: An existing obs column name.\nIf omitted: Keep the input's observation index.\nConditions: A missing column raises a usage error. Uniqueness options apply after the replacement.\nExample: Use sample_id.",
          "taffish:cli": {
            "origin": "local",
            "long": "--set-obs-names"
          }
        },
        {
          "id": "set_var_names",
          "label": "Feature index source",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--set-var-names",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Take feature names from a selected var column before preprocessing.\nValue: An existing var column name.\nIf omitted: Keep the input's feature index.\nConditions: A missing column raises a usage error. Uniqueness options apply after the replacement.\nExample: Use symbol.",
          "taffish:cli": {
            "origin": "local",
            "long": "--set-var-names"
          }
        },
        {
          "id": "skip_qc",
          "label": "Skip per-cell and per-feature QC",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--skip-qc"
          },
          "doc": "Purpose: Bypass the initial Scanpy QC metric calculation.\nValue: A switch with no value.\nIf omitted: Calculate QC metrics before filtering and scaling.\nConditions: Use obs.total_counts for retained cells if QC was computed. Skipping QC also avoids requiring its default top-feature ranks.\nExample: Enable --skip-qc.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-qc"
          }
        },
        {
          "id": "obs_unique",
          "label": "Make observation names unique",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--make-obs-names-unique"
          },
          "doc": "Purpose: Append numeric suffixes to later duplicate observation labels.\nValue: A switch with no value.\nIf omitted: Uniqueness is enabled by default.\nConditions: Runs after any obs-name replacement. A previously occupied suffix is skipped.\nExample: Enable --make-obs-names-unique.",
          "taffish:cli": {
            "origin": "local",
            "long": "--make-obs-names-unique"
          }
        },
        {
          "id": "obs_keep",
          "label": "Keep supplied observation names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--no-make-obs-names-unique"
          },
          "doc": "Purpose: Skip the release's duplicate observation-name repair.\nValue: A switch with no value.\nIf omitted: Normally make duplicate names unique.\nConditions: Duplicate values can leave an unusable identifier for a later viewer. Inspect the output obs index.\nExample: Enable --no-make-obs-names-unique with already unique identifiers.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-make-obs-names-unique"
          }
        },
        {
          "id": "var_unique",
          "label": "Make feature names unique",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--make-var-names-unique"
          },
          "doc": "Purpose: Append numeric suffixes to later duplicate feature labels.\nValue: A switch with no value.\nIf omitted: Uniqueness is enabled by default.\nConditions: Runs after any var-name replacement, preserving the first occurrence.\nExample: Enable --make-var-names-unique.",
          "taffish:cli": {
            "origin": "local",
            "long": "--make-var-names-unique"
          }
        },
        {
          "id": "var_keep",
          "label": "Keep supplied feature names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--no-make-var-names-unique"
          },
          "doc": "Purpose: Skip the release's duplicate feature-name repair.\nValue: A switch with no value.\nIf omitted: Normally make duplicate names unique.\nConditions: Inspect the output var index before using it as a lookup key.\nExample: Enable --no-make-var-names-unique with already unique identifiers.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-make-var-names-unique"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress, file-save messages and the notice for an omitted output appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "prepared_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Prepared H5AD files",
          "doc": "Collect H5AD outputs under the job working directory or its immediate subdirectories.",
          "outputBinding": {
            "glob": [
              "*.h5ad",
              "*/*.h5ad"
            ]
          }
        },
        {
          "id": "figure_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Layout plots",
          "doc": "Capture the Scanpy layout PDFs written under figures/.",
          "outputBinding": {
            "glob": [
              "figures/*_louvain.pdf"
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
          "doc": "Progress, file-save messages and the notice for an omitted output appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Usage errors, loader exceptions and dependency warnings appear on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Read prepared H5AD and 10x outputs, both plot files, all 80 QC counts, and the native Loom and option failures."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json"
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
                "input": "h5ad"
              },
              {
                "input": "loom"
              },
              {
                "input": "tenx"
              },
              {
                "input": "embedding"
              },
              {
                "input": "embedding2"
              },
              {
                "input": "recipe"
              },
              {
                "input": "output"
              },
              {
                "input": "plotting"
              },
              {
                "input": "sparse"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "set_obs_names"
              },
              {
                "input": "set_var_names"
              },
              {
                "input": "skip_qc"
              },
              {
                "input": "obs_unique"
              },
              {
                "input": "obs_keep"
              },
              {
                "input": "var_unique"
              },
              {
                "input": "var_keep"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "input-matrix",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "h5ad"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "loom"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tenx"
                  }
                }
              ]
            },
            "doc": "Provide one matrix file or one 10x directory.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": false
                }
              ]
            }
          },
          {
            "key": "h5ad-or-loom",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "h5ad"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "loom"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "h5ad-or-tenx",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "h5ad"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "tenx"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "loom-or-tenx",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "loom"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "tenx"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "obs_unique-or-obs_keep",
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
                          "input": "obs_unique"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "obs_unique"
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
                          "input": "obs_keep"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "obs_keep"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "var_unique-or-var_keep",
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
                          "input": "var_unique"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "var_unique"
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
                          "input": "var_keep"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "var_keep"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sparse-recipe",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "recipe"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "recipe"
                  },
                  "value": "none"
                }
              ]
            },
            "doc": "Sparse preprocessing accepts the basic recipe only.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sparse"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sparse"
                      },
                      "value": true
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
            "label": "Read this command's options",
            "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "h5ad",
            "label": "Prepare an H5AD",
            "doc": "Supply an H5AD with enough cells and features for filtering, QC and dimensionality reduction. The output file holds the viewer-ready layouts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "h5ad"
              },
              {
                "input": "output"
              },
              {
                "input": "embedding"
              },
              {
                "input": "recipe"
              },
              {
                "input": "sparse"
              },
              {
                "input": "skip_qc"
              },
              {
                "input": "set_obs_names"
              },
              {
                "input": "set_var_names"
              },
              {
                "input": "obs_keep"
              },
              {
                "input": "var_keep"
              },
              {
                "input": "obs_unique"
              },
              {
                "input": "var_unique"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an H5AD with enough cells and features for filtering, QC and dimensionality reduction. The output file holds the viewer-ready layouts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  }
                ]
              },
              {
                "key": "sparse",
                "doc": "Compute one sparse UMAP layout without QC.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "sparse"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_qc"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "names",
                "doc": "Use existing columns as axis identifiers and explicitly retain their already unique values.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "set_obs_names"
                    },
                    "value": "sample_id"
                  },
                  {
                    "ref": {
                      "input": "set_var_names"
                    },
                    "value": "symbol"
                  },
                  {
                    "ref": {
                      "input": "obs_keep"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "var_keep"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "unique",
                "doc": "Ensure duplicate identifiers are made unique on both axes, and permit replacing the explicitly named output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "obs_unique"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "var_unique"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "seurat",
                "doc": "Use the 180-cell, 1,600-feature variable-count fixture. Seurat retained 51 features and wrote a UMAP layout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "recipe-counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": "seurat"
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  }
                ]
              },
              {
                "key": "zheng",
                "doc": "Use the same 1,600-feature fixture. Zheng17 retained 999 features for this run and wrote a t-SNE layout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "recipe-counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "recipe"
                    },
                    "value": "zheng17"
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "tsne"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-h5ad",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "h5ad"
                      }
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "h5"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "tenx",
            "label": "Prepare a 10x directory",
            "doc": "Pass the complete Matrix Market directory as one positional input. Barcodes name the cells and the feature table names the matrix rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tenx"
              },
              {
                "input": "output"
              },
              {
                "input": "embedding"
              },
              {
                "input": "skip_qc"
              },
              {
                "input": "sparse"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "tenx"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass the complete Matrix Market directory as one positional input. Barcodes name the cells and the feature table names the matrix rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tenx"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tenx"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "tenx.h5ad"
                  }
                ]
              },
              {
                "key": "sparse",
                "doc": "Compute one sparse UMAP layout with QC skipped.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tenx"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "tenx"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "tenx.h5ad"
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  },
                  {
                    "ref": {
                      "input": "skip_qc"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sparse"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tenx",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tenx"
                      }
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "h5"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "loom",
            "label": "Read a Loom file with the optional loader",
            "doc": "Supply a compatible Loom file and an output path. On this stock ARM64 release the missing loompy reader stops the operation before output. A separately provisioned compatible reader would be required.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "loom"
              },
              {
                "input": "output"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "loom"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a compatible Loom file and an output path. On this stock ARM64 release the missing loompy reader stops the operation before output. A separately provisioned compatible reader would be required.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "loom"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.loom"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "converted.h5ad"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-loom",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "loom"
                      }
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "h5"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "plot",
            "label": "Save layout plots",
            "doc": "Supply data and enable plotting. With two separate embedding choices the tested release writes both PDFs and, when requested, an H5AD.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "h5ad"
              },
              {
                "input": "output"
              },
              {
                "input": "plotting"
              },
              {
                "input": "embedding"
              },
              {
                "input": "embedding2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "output"
              },
              {
                "input": "plotting"
              },
              {
                "input": "embedding"
              },
              {
                "input": "embedding2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply data and enable plotting. With two separate embedding choices the tested release writes both PDFs and, when requested, an H5AD.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "prepared.h5ad"
                  },
                  {
                    "ref": {
                      "input": "plotting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  },
                  {
                    "ref": {
                      "input": "embedding2"
                    },
                    "value": "tsne"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plot",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "plotting"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "plotting"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "h5",
              "plots"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "no-output",
            "label": "Compute without saving AnnData",
            "doc": "Supply an input and omit --output. The calculation still runs. The CLI reports that no file will be saved; plots can still be requested separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "h5ad"
              },
              {
                "input": "embedding"
              },
              {
                "input": "skip_qc"
              },
              {
                "input": "help"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "embedding"
              },
              {
                "input": "skip_qc"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an input and omit --output. The calculation still runs. The CLI reports that no file will be saved; plots can still be requested separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "h5ad"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "embedding"
                    },
                    "value": "umap"
                  },
                  {
                    "ref": {
                      "input": "skip_qc"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-no-output",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "h5ad"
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress, file-save messages and the notice for an omitted output appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Usage errors, loader exceptions and dependency warnings appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "h5",
            "label": "Prepared AnnData",
            "doc": "Read the named H5AD for retained observation and feature identifiers, the graph, obs.louvain and obsm['X_umap'] or obsm['X_tsne']. On the QC fixture, obs.total_counts matched all 80 original row sums, totalling 70,748. Use the original counts for cells removed by filtering.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                }
              ]
            }
          },
          {
            "key": "plots",
            "label": "Layout figures",
            "doc": "With --plotting, the selected algorithms write PDF files in figures/ in the tested Linux release, including umap_louvain.pdf or tsne_louvain.pdf.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/prepare.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/prepare-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/example-data-01/files/recipes.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "plotting"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "plotting"
                      },
                      "value": true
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
      "id": "#annotate",
      "class": "CommandLineTool",
      "label": "Pass an H5AD to a cell-type annotation model",
      "doc": "Select a compatible model and query H5AD, then give a separate output or explicitly allow in-place prediction. The native CLI locates or extracts the model, prepares its prediction arguments and invokes MLflow. The pinned ARM64 image has no mlflow executable. Only the retrieval, command arguments and failure paths were checked.",
      "baseCommand": [
        "taf-cellxgene",
        "cellxgene",
        "annotate"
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
          "doc": "Purpose: Print the option reference for this particular entry and exit.\nValue: A switch with no value.\nIf omitted: Continue parsing the chosen task.\nConditions: No data is needed for help.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "input",
          "label": "Query AnnData",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 152,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the file for which a compatible model would predict cell labels.\nValue: An existing readable H5AD File.\nIf omitted: Required for annotation.\nConditions: Its counts, identifiers and columns must suit the model. The packaged CLI requires a separate prediction runner.\nExample: Use counts.h5ad."
        },
        {
          "id": "model",
          "label": "Local model archive",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--model-url",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Locate a locally available model archive for retrieval and extraction.\nValue: A File such as a ZIP archive with the compatible model contents.\nIf omitted: A model location is required.\nConditions: A fresh cache path triggers unpacking. The fixed ARM64 image lacks the mlflow executable. The test ZIP only demonstrates the retrieval boundary.\nExample: Use identity-model.zip for the fixture check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-url",
            "short": "-m"
          }
        },
        {
          "id": "model_uri",
          "label": "Model location or cache key",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--model-url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply an S3 model archive location or an identifier whose extracted model is already in the configured cache.\nValue: A location string with a stable archive basename, for example s3://example-bucket/models/panel.zip.\nIf omitted: A local model File can supply the required option instead.\nConditions: An uncached ordinary directory failed archive unpacking. A cache hit is based on the basename without its final extension. Actual S3 access was not tested.\nExample: Use panel.zip with a prepared model-cache/panel directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-url",
            "short": "-m"
          }
        },
        {
          "id": "output_h5ad_file",
          "label": "Annotated output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--output-h5ad-file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the target H5AD path to the downstream prediction model.\nValue: A writable output path, normally ending in .h5ad.\nIf omitted: With --overwrite and an omitted path the program passes the input path. With neither it passes an empty output string to the runner.\nConditions: An existing output file requires --overwrite. Check that a usable file and expected fields actually exist after a prediction.\nExample: Use annotated.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-h5ad-file",
            "short": "-o"
          }
        },
        {
          "id": "overwrite",
          "label": "Permit overwriting annotation output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Allow an existing output file or explicitly select in-place model output when no separate path is given.\nValue: A switch with no value.\nIf omitted: The native validator rejects an existing named file.\nConditions: In-place use needs a writable copy of the input. A runner's read-only staged File cannot be assumed writable or persistent.\nExample: Enable --overwrite on a disposable writable copy.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite"
          }
        },
        {
          "id": "annotation_prefix",
          "label": "Annotation naming prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--annotation-prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Build a common prefix for prediction outputs in obs, obsm and uns.\nValue: One text prefix, combined with cell_type and an optional run name.\nIf omitted: Use cxg.\nConditions: Exact keys and resulting arrays are model-dependent. Read the saved H5AD.\nExample: Set --annotation-prefix demo.",
          "taffish:cli": {
            "origin": "local",
            "long": "--annotation-prefix",
            "short": "-c"
          }
        },
        {
          "id": "run_name",
          "label": "Prediction run suffix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--run-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Include a run name in the constructed annotation prefix.\nValue: One text suffix for distinguishing repeated predictions.\nIf omitted: Use just the naming prefix and annotation type.\nConditions: Runs reusing the same effective name may target the same model-generated fields.\nExample: Use run1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--run-name",
            "short": "-n"
          }
        },
        {
          "id": "counts_layer",
          "label": "AnnData raw-count layer",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--counts-layer",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Ask the model to read raw counts from a named AnnData layer.\nValue: A layer name present in the query H5AD.\nIf omitted: The native help describes raw.X when present, otherwise X.\nConditions: This is passed to the model. The local CLI and its help do not check that the layer exists.\nExample: Use counts for a query prepared with layers['counts'].",
          "taffish:cli": {
            "origin": "local",
            "long": "--counts-layer",
            "short": "-l"
          }
        },
        {
          "id": "gene_column_name",
          "label": "Feature-name field for matching",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--gene-column-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the model which var column contains feature names for reference matching.\nValue: A var column present in the input.\nIf omitted: The native help describes var.index for gene names.\nConditions: Verify names and identifier conventions against the chosen model.\nExample: Use symbol.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-column-name",
            "short": "-g"
          }
        },
        {
          "id": "classifier",
          "label": "Model classifier level",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--classifier",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a classifier level recognized by the chosen cell-type model.\nValue: Model-defined text.\nIf omitted: Pass default to the prediction model.\nConditions: Classifiers are model-specific. Check the model's documented levels.\nExample: Use default.",
          "taffish:cli": {
            "origin": "local",
            "long": "--classifier"
          }
        },
        {
          "id": "organism",
          "label": "Query organism for feature mapping",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--organism",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Specify the organism value passed to the cell-type model for gene-name handling.\nValue: Exactly Homo sapiens or Mus musculus, including the space and case.\nIf omitted: Pass Homo sapiens.\nConditions: This selects a model argument. It does not independently identify the query organism.\nExample: Use Mus musculus as one argument.",
          "taffish:cli": {
            "origin": "local",
            "long": "--organism"
          }
        },
        {
          "id": "model_cache_dir",
          "label": "Extracted model cache",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--model-cache-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the directory that stores model folders, including models extracted from a local archive.\nValue: A writable directory path for cache creation or refresh.\nIf omitted: Use .models_cache in the working directory.\nConditions: The native runner command splits a constructed text command. Use a cache path and extracted model basename without whitespace. The cache can persist even if prediction fails.\nExample: Use model-cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-cache-dir"
          }
        },
        {
          "id": "cache",
          "label": "Reuse a cached model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--use-model-cache"
          },
          "doc": "Purpose: Use an existing model directory derived from the archive basename.\nValue: A switch with no value.\nIf omitted: Reuse is enabled.\nConditions: A cache hit skips retrieval. The local runner is still required for prediction.\nExample: Enable --use-model-cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-model-cache"
          }
        },
        {
          "id": "no_cache",
          "label": "Refresh the extracted model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--no-use-model-cache"
          },
          "doc": "Purpose: Retrieve and unpack even if the model directory already exists.\nValue: A switch with no value.\nIf omitted: An existing extracted path can be reused.\nConditions: Files in the selected cache may be overwritten. A local archive suffices for this step.\nExample: Enable --no-use-model-cache with a disposable cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-use-model-cache"
          }
        },
        {
          "id": "gpu",
          "label": "Request model GPU execution",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--use-gpu"
          },
          "doc": "Purpose: Forward a true use_gpu value to the prediction runner.\nValue: A switch with no value.\nIf omitted: GPU use is requested by default.\nConditions: Actual GPU operation depends on the model, runner, backend and hardware.\nExample: Enable --use-gpu on appropriately equipped infrastructure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-gpu"
          }
        },
        {
          "id": "cpu",
          "label": "Request model CPU execution",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--no-use-gpu"
          },
          "doc": "Purpose: Forward a false use_gpu value to the prediction runner.\nValue: A switch with no value.\nIf omitted: The native default requests GPU.\nConditions: The stock package still needs an external prediction runner, even for CPU.\nExample: Enable --no-use-gpu.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-use-gpu"
          }
        },
        {
          "id": "mlflow_env_manager",
          "label": "Model execution environment",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "virtualenv",
                "conda",
                "local"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--mlflow-env-manager"
          },
          "doc": "Purpose: Select how the model runner prepares its environment.\nValue: virtualenv builds an isolated environment, conda uses Conda, local uses the current environment.\nIf omitted: Pass virtualenv.\nConditions: A functioning MLflow executable and compatible model dependencies are prerequisites. The fixed image lacks the executable.\nExample: Choose local for an already prepared compatible environment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mlflow-env-manager"
          }
        },
        {
          "id": "annotation_type",
          "label": "Native annotation type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "cell_type"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--annotation-type"
          },
          "doc": "Purpose: Select the internal cell-type prediction branch.\nValue: The sole accepted value is cell_type.\nIf omitted: Use cell_type.\nConditions: The pinned release keeps this option hidden from normal help. Other annotation types are unavailable.\nExample: Use cell_type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--annotation-type",
            "short": "-a"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress, cache status and any available downstream runner's merged output are printed here. If that runner returns nonzero, this CLI prints Annotation failed! and can exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "annotation_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Model-written H5AD files",
          "doc": "Collect matching output H5AD paths written within the job. A staged input selected for in-place updates may be read-only and outside the output collector.",
          "outputBinding": {
            "glob": [
              "*.h5ad",
              "*/*.h5ad"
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
          "doc": "Progress, cache status and any available downstream runner's merged output are printed here. If that runner returns nonzero, this CLI prints Annotation failed! and can exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Click usage errors and the stock missing-executable traceback are written to stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Real release unpacked a fixture archive and reported the missing MLflow executable; a real label prediction was not possible in this image."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-02/result.json"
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
                "input": "input"
              },
              {
                "input": "model"
              },
              {
                "input": "model_uri"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "annotation_prefix"
              },
              {
                "input": "run_name"
              },
              {
                "input": "counts_layer"
              },
              {
                "input": "gene_column_name"
              },
              {
                "input": "classifier"
              },
              {
                "input": "organism"
              },
              {
                "input": "model_cache_dir"
              },
              {
                "input": "cache"
              },
              {
                "input": "no_cache"
              },
              {
                "input": "gpu"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mlflow_env_manager"
              },
              {
                "input": "annotation_type"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "query-dataset",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            "doc": "Pass an existing query H5AD for annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": false
                }
              ]
            }
          },
          {
            "key": "model-location",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "model"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_uri"
                  }
                }
              ]
            },
            "doc": "Pass --model-url as a local archive or a model location.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": false
                }
              ]
            }
          },
          {
            "key": "model-or-model_uri",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_uri"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "gpu-or-cpu",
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
                          "input": "gpu"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "gpu"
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
                          "input": "cpu"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "cpu"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "cache-or-no_cache",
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
                          "input": "cache"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "cache"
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
                          "input": "no_cache"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_cache"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Choose one representation of this selection in the form.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "organism-name",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "Homo sapiens"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "Mus musculus"
                }
              ]
            },
            "doc": "Choose one of the two case-sensitive organism names.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ],
            "when": {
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
                          "input": "help"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "help"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "organism"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read this command's options",
            "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                "doc": "Request the release-specific help without supplying a dataset. Read stdout for flags, inputs and available modes.",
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
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "archive",
            "label": "Use a local model archive",
            "doc": "Use a compatible local archive, a query H5AD and a separate writable output. The example fixture archive demonstrates extraction and the subsequent missing-runner diagnostic on the stock image; a complete scientific model is required for prediction.",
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
                "input": "model"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "organism"
              },
              {
                "input": "cpu"
              },
              {
                "input": "classifier"
              },
              {
                "input": "mlflow_env_manager"
              },
              {
                "input": "run_name"
              },
              {
                "input": "annotation_prefix"
              },
              {
                "input": "gene_column_name"
              },
              {
                "input": "annotation_type"
              },
              {
                "input": "counts_layer"
              },
              {
                "input": "gpu"
              },
              {
                "input": "model_cache_dir"
              },
              {
                "input": "no_cache"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "model"
              },
              {
                "input": "output_h5ad_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a compatible local archive, a query H5AD and a separate writable output. The example fixture archive demonstrates extraction and the subsequent missing-runner diagnostic on the stock image; a complete scientific model is required for prediction.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "identity-model.zip"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  }
                ]
              },
              {
                "key": "cpu",
                "doc": "Pass the mouse organism and an explicit CPU request to the runner. The model should define the selected classifier.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "identity-model.zip"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  },
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "Mus musculus"
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "classifier"
                    },
                    "value": "default"
                  },
                  {
                    "ref": {
                      "input": "mlflow_env_manager"
                    },
                    "value": "local"
                  },
                  {
                    "ref": {
                      "input": "run_name"
                    },
                    "value": "run1"
                  },
                  {
                    "ref": {
                      "input": "annotation_prefix"
                    },
                    "value": "demo"
                  },
                  {
                    "ref": {
                      "input": "gene_column_name"
                    },
                    "value": "symbol"
                  },
                  {
                    "ref": {
                      "input": "annotation_type"
                    },
                    "value": "cell_type"
                  }
                ]
              },
              {
                "key": "counts",
                "doc": "Use a query that provides a named raw-count layer and a compatible GPU-enabled model environment.",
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
                      "location": "layered.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "identity-model.zip"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  },
                  {
                    "ref": {
                      "input": "counts_layer"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "gpu"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "Homo sapiens"
                  }
                ]
              },
              {
                "key": "refresh",
                "doc": "Re-extract the local archive to a writable model-cache and allow replacing a named output.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "identity-model.zip"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  },
                  {
                    "ref": {
                      "input": "model_cache_dir"
                    },
                    "value": "model-cache"
                  },
                  {
                    "ref": {
                      "input": "no_cache"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archive",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_h5ad_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotated",
              "cache-dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "cached",
            "label": "Reuse an extracted local model",
            "doc": "Prepare model-cache/panel in the working environment. The basename panel.zip selects that extracted directory when cache reuse is enabled. A working runner would then be needed to write the H5AD.",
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
                "input": "model_uri"
              },
              {
                "input": "model_cache_dir"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "cache"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "model_uri"
              },
              {
                "input": "model_cache_dir"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "cache"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare model-cache/panel in the working environment. The basename panel.zip selects that extracted directory when cache reuse is enabled. A working runner would then be needed to write the H5AD.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_uri"
                    },
                    "value": "panel.zip"
                  },
                  {
                    "ref": {
                      "input": "model_cache_dir"
                    },
                    "value": "model-cache"
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cached",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_h5ad_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotated",
              "cache-dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "remote",
            "label": "Retrieve an S3 model archive",
            "doc": "Provide a reachable S3-compatible model location with the required access, writable cache and output. This release's remote retrieval and model inference were not exercised offline.",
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
                "input": "model_uri"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "no_cache"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "model_uri"
              },
              {
                "input": "output_h5ad_file"
              },
              {
                "input": "no_cache"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a reachable S3-compatible model location with the required access, writable cache and output. This release's remote retrieval and model inference were not exercised offline.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_uri"
                    },
                    "value": "s3://example-bucket/models/panel.zip"
                  },
                  {
                    "ref": {
                      "input": "output_h5ad_file"
                    },
                    "value": "annotated.h5ad"
                  },
                  {
                    "ref": {
                      "input": "no_cache"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-remote",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_uri"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_h5ad_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotated",
              "cache-dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "in-place",
            "label": "Select a writable input copy as the model destination",
            "doc": "Supply a model and a writable disposable query copy, allow overwrite and omit a separate output. The CLI forwards the input path to the runner. Locate that same file after a successful model run.",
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
                "input": "model"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "help"
              },
              {
                "input": "output_h5ad_file"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "model"
              },
              {
                "input": "overwrite"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a model and a writable disposable query copy, allow overwrite and omit a separate output. The CLI forwards the input path to the runner. Locate that same file after a successful model run.",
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
                      "location": "counts.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": {
                      "class": "File",
                      "location": "identity-model.zip"
                    }
                  },
                  {
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-in-place",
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
                              "input": "help"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "help"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "overwrite"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "overwrite"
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
                          "input": "output_h5ad_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotated",
              "cache-dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress, cache status and any available downstream runner's merged output are printed here. If that runner returns nonzero, this CLI prints Annotation failed! and can exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Click usage errors and the stock missing-executable traceback are written to stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "annotated",
            "label": "Model-written H5AD",
            "doc": "A working model and runner must create or update the target H5AD. Inspect its actual obs prediction and confidence fields, obsm embeddings and uns metadata. Prefix, cell_type and any run name form the field prefix. The stock image did not produce predicted labels.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
            ]
          },
          {
            "key": "cache-dir",
            "label": "Extracted model files",
            "doc": "An archive can be unpacked to the cache directory under its basename without its last extension before the prediction runner is invoked. A failed prediction can leave this folder in place.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/cli/annotate.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/annotate/annotation_types.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/source/installed/server/common/utils/data_locator.py",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/distribution-02/annotate-help/stdout",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellxgene/1.3.0-r1/rev-1/edges-02/observations.json"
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
