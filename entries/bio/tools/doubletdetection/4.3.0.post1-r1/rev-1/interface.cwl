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
  "taffish:entryBasis": "The exact release provides its host launcher and one package-owned file-in/file-out helper. The upstream Python library is accessible to user-written analysis scripts. Generic Python, pip and commands inherited from the base image are outside this command inventory.",
  "taffish:app": {
    "repository": "https://github.com/taffish/doubletdetection",
    "name": "doubletdetection",
    "version": "4.3.0.post1-r1",
    "command": "taf-doubletdetection"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a DoubletDetection task",
      "doc": "Read the wrapper guide with --help or -h. Use the file helper to score one sample's raw, unnormalized cell-by-gene counts. Choose H5AD X, a named layer, the raw slot, or a dense TSV. Read the helper-specific flags with doubletdetection-run --help or -- --help. For custom use of the packaged DoubletDetection Python API, a user-supplied script can be invoked manually with taf-doubletdetection python analysis.py. Its inputs and outputs are defined by that script.",
      "baseCommand": [
        "taf-doubletdetection",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report from standard output in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress, warnings or failure diagnostics.",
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
          "doc": "Read the report from standard output in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-default",
            "#helper-help",
            "#score"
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
            "label": "Choose a DoubletDetection task",
            "doc": "Read the wrapper guide with --help or -h. Use the file helper to score one sample's raw, unnormalized cell-by-gene counts. Choose H5AD X, a named layer, the raw slot, or a dense TSV. Read the helper-specific flags with doubletdetection-run --help or -- --help. For custom use of the packaged DoubletDetection Python API, a user-supplied script can be invoked manually with taf-doubletdetection python analysis.py. Its inputs and outputs are defined by that script.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No input files or standard input are required."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the wrapper guide with --help or -h. Use the file helper to score one sample's raw, unnormalized cell-by-gene counts. Choose H5AD X, a named layer, the raw slot, or a dense TSV. Read the helper-specific flags with doubletdetection-run --help or -- --help. For custom use of the packaged DoubletDetection Python API, a user-supplied script can be invoked manually with taf-doubletdetection python analysis.py. Its inputs and outputs are defined by that script.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report from standard output in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the wrapper release",
      "doc": "Use --version or -v to print the artifact, package, exact version, kind and repository. No count analysis is started.",
      "baseCommand": [
        "taf-doubletdetection",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report from standard output in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress, warnings or failure diagnostics.",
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
          "doc": "Read the report from standard output in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md"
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
            "label": "Identify the wrapper release",
            "doc": "Use --version or -v to print the artifact, package, exact version, kind and repository. No count analysis is started.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No input files or standard input are required."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --version or -v to print the artifact, package, exact version, kind and repository. No count analysis is started.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report from standard output in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#compile-default",
      "class": "CommandLineTool",
      "label": "Inspect the default launch command",
      "doc": "Print the shell expansion for the default doubletdetection-run invocation. The displayed command alone has no input or output directory. The launcher can also preview a supplied analysis command with --compile followed by its helper arguments.",
      "baseCommand": [
        "taf-doubletdetection",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report from standard output in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress, warnings or failure diagnostics.",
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
          "doc": "Read the report from standard output in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/src/main.taf"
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
            "label": "Inspect the default launch command",
            "doc": "Print the shell expansion for the default doubletdetection-run invocation. The displayed command alone has no input or output directory. The launcher can also preview a supplied analysis command with --compile followed by its helper arguments.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No input files or standard input are required."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the shell expansion for the default doubletdetection-run invocation. The displayed command alone has no input or output directory. The launcher can also preview a supplied analysis command with --compile followed by its helper arguments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report from standard output in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#helper-help",
      "class": "CommandLineTool",
      "label": "Read the helper option list",
      "doc": "Show the packaged argument parser's options. The helper also accepts -h. To reach this help via the default command, use taf-doubletdetection -- --help.",
      "baseCommand": [
        "taf-doubletdetection",
        "doubletdetection-run",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the report from standard output in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress, warnings or failure diagnostics.",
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
          "doc": "Read the report from standard output in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the helper option list",
            "doc": "Show the packaged argument parser's options. The helper also accepts -h. To reach this help via the default command, use taf-doubletdetection -- --help.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No input files or standard input are required."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Show the packaged argument parser's options. The helper also accepts -h. To reach this help via the default command, use taf-doubletdetection -- --help.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/native-01/work/cases/help/stdout",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the report from standard output in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/native-01/work/cases/help/stdout",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/native-01/work/cases/help/stdout",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/host-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#score",
      "class": "CommandLineTool",
      "label": "Score potential doublets in one sample",
      "doc": "Score the rows of one unnormalized count matrix and preserve their cell IDs. The default packaged helper also accepts the same analysis arguments after taf-doubletdetection --. The helper never splits a matrix by sample or drops cells based on the calls. Use separate output directories for separate samples or parameter settings.",
      "baseCommand": [
        "taf-doubletdetection",
        "doubletdetection-run"
      ],
      "inputs": [
        {
          "id": "h5ad",
          "label": "AnnData count file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--h5ad",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read one AnnData object and retain its cell identities and annotations.\nValue: An H5AD file with cells in rows and genes in columns. Use finite, nonnegative raw UMI counts in the selected matrix.\nIf omitted: The helper requires --matrix-tsv when no H5AD file is supplied.\nConditions: Choose one input file. The default matrix is X. A named layer or the raw slot must exist when selected.\nExample: sample.h5ad reads its X matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--h5ad"
          }
        },
        {
          "id": "matrix_tsv",
          "label": "Cell-by-gene TSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--matrix-tsv",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Build an AnnData object from a dense, tab-delimited table.\nValue: The header names the genes. Column one contains cell IDs; each remaining column contains numeric raw counts for one gene.\nIf omitted: The helper requires --h5ad when no TSV is supplied.\nConditions: Supply one nonempty matrix with cells down the rows. Negative counts are rejected. The layer and raw selectors have no effect on TSV inputs.\nExample: counts.tsv contains one header and one row per cell.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrix-tsv"
          }
        },
        {
          "id": "layer",
          "label": "Named AnnData layer",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--layer",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a named counts matrix in an H5AD file while retaining the original AnnData for output.\nValue: The exact, case-sensitive key from adata.layers.\nIf omitted: H5AD uses X unless --use-raw is active. An empty layer name also falls back to X.\nConditions: A missing nonempty layer raises an error when the layer is selected. --use-raw takes precedence even if the named layer is missing. TSV input ignores this selector.\nExample: counts selects adata.layers['counts'].",
          "taffish:cli": {
            "origin": "local",
            "long": "--layer"
          },
          "taffish:nativeDefault": {
            "doc": "H5AD uses X unless --use-raw is active. An empty layer name also falls back to X."
          }
        },
        {
          "id": "use_raw",
          "label": "Use the AnnData raw slot",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--use-raw"
          },
          "doc": "Purpose: Score cells with adata.raw.X. A raw slot stores a matrix snapshot; check that its values are raw UMI counts.\nValue: Enable the switch without an argument.\nIf omitted: The helper uses the requested layer, or X when no nonempty layer is selected.\nConditions: For H5AD input an absent raw slot stops the run. This switch overrides --layer. TSV input ignores it. The manifest's genes field still counts adata.n_vars.\nExample: Enable --use-raw when sample.h5ad contains raw counts in its raw slot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-raw"
          },
          "taffish:nativeDefault": {
            "doc": "The helper uses the requested layer, or X when no nonempty layer is selected."
          }
        },
        {
          "id": "outdir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the result directory and write scores, run metadata and the requested optional products there.\nValue: A writable directory path. Choose a new relative subdirectory for CWL collection.\nIf omitted: The helper requires an output directory for every analysis.\nConditions: The helper creates parents before reading counts. Existing names can be replaced and a failed run can leave an empty or partial directory. versions.tsv and run.manifest.json have fixed names even when the prefix differs.\nExample: sample-qc collects one sample's complete run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          }
        },
        {
          "id": "prefix",
          "label": "Sample filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the leading text of the score table, annotated H5AD and diagnostic plot filenames.\nValue: Use a plain filename component such as donorA. The helper interpolates this string verbatim.\nIf omitted: Use doubletdetection as the prefix.\nConditions: No filename-character check is applied. A slash or absolute prefix changes where prefixed products are written. Use a separate output directory per run, including when prefixes differ.\nExample: donorA produces donorA.doublet_scores.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix"
          },
          "taffish:nativeDefault": {
            "doc": "Use doubletdetection as the prefix."
          }
        },
        {
          "id": "boost_rate",
          "label": "Synthetic doublet fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--boost-rate"
          },
          "doc": "Purpose: Set how many artificial doublets are generated for each fit relative to the observed cell count.\nValue: A numeric fraction. The synthetic count is the integer part of the effective fraction times the number of cells.\nIf omitted: The helper requests 0.25.\nConditions: Without --replace, the classifier caps values above 0.5 at 0.5 and issues a warning. The manifest records the requested value. Too few cells or synthetic pairs can prevent clustering.\nExample: 0.25 creates 27 artificial pairs for 108 observed cells.",
          "taffish:cli": {
            "origin": "local",
            "long": "--boost-rate"
          },
          "taffish:nativeDefault": {
            "doc": "The helper requests 0.25."
          }
        },
        {
          "id": "n_components",
          "label": "Principal components",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--n-components"
          },
          "doc": "Purpose: Set the PCA dimension used to group observed cells together with artificial doublets.\nValue: A positive number of components supported by the augmented matrix dimensions.\nIf omitted: The helper requests 30. When the requested number is 30 and a positive gene limit is smaller, the classifier caps it to that limit.\nConditions: An explicitly different count cannot exceed a positive top-gene cap. Available genes, augmented cells and PCA solver constraints can further limit the usable value.\nExample: 5 uses five components on the small example matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-components"
          },
          "taffish:nativeDefault": {
            "doc": "The helper requests 30. When the requested number is 30 and a positive gene limit is smaller, the classifier caps it to that limit."
          }
        },
        {
          "id": "n_top_var_genes",
          "label": "Highest-variance genes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--n-top-var-genes"
          },
          "doc": "Purpose: Limit the genes used for fitting to those with the largest variance in the supplied counts.\nValue: A gene count. Zero uses all genes. This classifier floors negative values at zero.\nIf omitted: The helper requests 10000. When this is at least the input gene count, it keeps all genes.\nConditions: The classifier checks the positive limit against the PCA component count. This selection changes fitting and leaves the feature axis of the annotated input intact.\nExample: 0 retains all 60 genes of the example matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-top-var-genes"
          },
          "taffish:nativeDefault": {
            "doc": "The helper requests 10000. When this is at least the input gene count, it keeps all genes."
          }
        },
        {
          "id": "replace",
          "label": "Reuse synthetic parents",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--replace"
          },
          "doc": "Purpose: Let a source cell contribute as a parent more than once within an iteration.\nValue: Enable the switch without an argument; parents are drawn in pairs.\nIf omitted: Draw parents without replacement within each fit.\nConditions: The no-replacement path caps boost rates above 0.5. Enabling replacement permits higher synthetic fractions.\nExample: Enable --replace with --boost-rate 0.6 to request more synthetic pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--replace"
          },
          "taffish:nativeDefault": {
            "doc": "Draw parents without replacement within each fit."
          }
        },
        {
          "id": "clustering_algorithm",
          "label": "Clustering method",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "leiden",
                "phenograph"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--clustering-algorithm"
          },
          "doc": "Purpose: Select how the classifier finds clusters before testing enrichment of synthetic doublets.\nValue: leiden uses Scanpy Leiden clustering. phenograph uses PhenoGraph and its own neighborhood clustering.\nIf omitted: The packaged CLI chooses leiden.\nConditions: The helper accepts only leiden and phenograph. PhenoGraph lacks the same seed control and can yield different results between runs. The fixed arm64 image failed within PhenoGraph on the packaged synthetic matrix. The amd64 image produced per-cell results with the same TSV. Leiden was tested on arm64.\nExample: Choose phenograph for the PhenoGraph form of the shared helper.",
          "taffish:cli": {
            "origin": "local",
            "long": "--clustering-algorithm"
          },
          "taffish:nativeDefault": {
            "doc": "The packaged CLI chooses leiden."
          }
        },
        {
          "id": "n_iters",
          "label": "Classifier iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--n-iters"
          },
          "doc": "Purpose: Set the number of fits and the rule for making each cell's final call.\nValue: A positive iteration count. With multiple fits the classifier votes across fits. With one fit it estimates a cutoff from cluster synthetic fractions.\nIf omitted: The helper runs 10 fits.\nConditions: One fit produces suggested_score_cutoff in place of voting_average. Its cutoff applies to the cluster synthetic fraction, while the reported doubletdetection_score uses negative log p-values.\nExample: 2 permits a two-fit vote. Set 1 to inspect the one-fit score-cutoff output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-iters"
          },
          "taffish:nativeDefault": {
            "doc": "The helper runs 10 fits."
          }
        },
        {
          "id": "pseudocount",
          "label": "Normalization pseudocount",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--pseudocount"
          },
          "doc": "Purpose: Set the additive constant used during the classifier's log normalization before PCA.\nValue: A positive numeric offset in the normalization step.\nIf omitted: The helper uses 0.1.\nConditions: The combination of a pseudocount of 1 and omitted standard scaling allows the sparse log1p path. Other choices affect memory use on large matrices.\nExample: 1 selects a unit offset.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pseudocount"
          },
          "taffish:nativeDefault": {
            "doc": "The helper uses 0.1."
          }
        },
        {
          "id": "random_state",
          "label": "Random seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--random-state"
          },
          "doc": "Purpose: Seed synthetic-parent selection and the supported stochastic steps of PCA and Scanpy clustering.\nValue: An integer accepted as a random-number seed.\nIf omitted: The helper uses 0.\nConditions: PhenoGraph does not expose the same seed control. A fixed seed cannot guarantee identical PhenoGraph assignments.\nExample: 7 repeats the seed in the packaged smoke example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--random-state"
          },
          "taffish:nativeDefault": {
            "doc": "The helper uses 0."
          }
        },
        {
          "id": "standard_scaling",
          "label": "Scale normalized genes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--standard-scaling"
          },
          "doc": "Purpose: Apply standard feature scaling to normalized counts before PCA.\nValue: Enable the switch without an argument.\nIf omitted: The helper leaves standard scaling disabled.\nConditions: Scaling can require a dense matrix and increase memory use.\nExample: Enable --standard-scaling for the counts-layer example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--standard-scaling"
          },
          "taffish:nativeDefault": {
            "doc": "The helper leaves standard scaling disabled."
          }
        },
        {
          "id": "n_jobs",
          "label": "Parallel workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--n-jobs"
          },
          "doc": "Purpose: Set the Scanpy job count during fitting and pass it to PhenoGraph when selected.\nValue: An integer worker count for the chosen backend.\nIf omitted: The helper uses one worker.\nConditions: Available CPU and memory bound useful parallelism. Iterations still run one after another in the fitted classifier.\nExample: 1 runs the example on a single worker.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n-jobs"
          },
          "taffish:nativeDefault": {
            "doc": "The helper uses one worker."
          }
        },
        {
          "id": "p_thresh",
          "label": "Per-fit enrichment threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--p-thresh"
          },
          "doc": "Purpose: For multiple iterations, mark a cell positive in a fit when its cluster's enrichment p-value is at most this threshold.\nValue: A positive p-value threshold, normally no greater than 1.\nIf omitted: The helper supplies 1e-16 to predict.\nConditions: With one fit labels use the estimated cluster-fraction cutoff. The convergence plot still uses the supplied p-value and vote thresholds.\nExample: 1e-10 sets a less stringent per-fit threshold than the packaged default.",
          "taffish:cli": {
            "origin": "local",
            "long": "--p-thresh"
          },
          "taffish:nativeDefault": {
            "doc": "The helper supplies 1e-16 to predict."
          }
        },
        {
          "id": "voter_thresh",
          "label": "Fraction of positive votes",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--voter-thresh"
          },
          "doc": "Purpose: For multiple fits, classify a cell as a doublet when its fraction of positive votes reaches the specified threshold.\nValue: A fraction of votes, conventionally between 0 and 1, inclusive.\nIf omitted: With the default threshold, a voting fraction of at least 0.5 yields a positive call in a multi-fit run.\nConditions: One-fit labels use a separate cutoff. The score TSV holds the voting fraction when available; doubletdetection_score is a different statistic.\nExample: 0.75 requires at least three quarters of valid votes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--voter-thresh"
          },
          "taffish:nativeDefault": {
            "doc": "With the default threshold, a voting fraction of at least 0.5 yields a positive call in a multi-fit run."
          }
        },
        {
          "id": "no_plot",
          "label": "Omit both diagnostic plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--no-plot"
          },
          "doc": "Purpose: Skip the convergence-by-iteration and threshold-grid plots. The two files have .png names and contain single-page PDFs in this version.\nValue: Enable the switch without an argument.\nIf omitted: The helper writes both plots after writing the cell-level scores and optional H5AD.\nConditions: The score table, versions and run manifest still belong to a completed run. Existing plot files in a reused directory can be stale.\nExample: Enable --no-plot for a tabular run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-plot"
          },
          "taffish:nativeDefault": {
            "doc": "The helper writes both plots after writing the cell-level scores and optional H5AD."
          }
        },
        {
          "id": "no_h5ad",
          "label": "Omit annotated H5AD",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--no-h5ad"
          },
          "doc": "Purpose: Suppress writing the input AnnData with score and call columns added to obs.\nValue: Enable the switch without an argument.\nIf omitted: Write <prefix>.annotated.h5ad.\nConditions: The score TSV is still written. Plot selection is independent. A TSV input normally produces a newly constructed, annotated H5AD.\nExample: Enable --no-h5ad when the cell table is sufficient.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-h5ad"
          },
          "taffish:nativeDefault": {
            "doc": "Write <prefix>.annotated.h5ad."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Pass verbose=False to the fitted classifier to reduce its informational output.\nValue: Enable the switch without an argument.\nIf omitted: The helper passes verbose=True.\nConditions: Warnings and the iteration progress display can still appear on stderr. Scores and manifest are written to files.\nExample: Enable --quiet while retaining warnings and result files.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          },
          "taffish:nativeDefault": {
            "doc": "The helper passes verbose=True."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Verbose classifier messages may use standard output. Read per-cell results from the named TSV in the result directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Progress, warnings or failure diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "analysis_directory",
          "type": "Directory",
          "label": "Sample result directory",
          "doc": "Directory containing the score table, manifest, versions and selected optional products.",
          "outputBinding": {
            "glob": "$(inputs.outdir)"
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
          "doc": "Verbose classifier messages may use standard output. Read per-cell results from the named TSV in the result directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py"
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
            "key": "source",
            "label": "Count source",
            "inputs": [
              {
                "input": "h5ad"
              },
              {
                "input": "matrix_tsv"
              },
              {
                "input": "layer"
              },
              {
                "input": "use_raw"
              }
            ]
          },
          {
            "key": "destination",
            "label": "Destination and naming",
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "prefix"
              }
            ]
          },
          {
            "key": "fitting",
            "label": "Fitting and calls",
            "inputs": [
              {
                "input": "boost_rate"
              },
              {
                "input": "n_components"
              },
              {
                "input": "n_top_var_genes"
              },
              {
                "input": "replace"
              },
              {
                "input": "clustering_algorithm"
              },
              {
                "input": "n_iters"
              },
              {
                "input": "pseudocount"
              },
              {
                "input": "random_state"
              },
              {
                "input": "standard_scaling"
              },
              {
                "input": "n_jobs"
              },
              {
                "input": "p_thresh"
              },
              {
                "input": "voter_thresh"
              }
            ]
          },
          {
            "key": "outputs",
            "label": "Optional files and progress",
            "inputs": [
              {
                "input": "no_plot"
              },
              {
                "input": "no_h5ad"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-count-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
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
                          "input": "matrix_tsv"
                        }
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
                        "input": "matrix_tsv"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "h5ad"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Supply exactly one input source, H5AD or TSV.",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "h5ad-x",
            "label": "Score the main AnnData matrix",
            "doc": "Use X when it already contains raw counts. Leave the layer selector and raw switch inactive. The minimal example lets the helper choose its defaults and writes the score TSV, H5AD, two PDF plots and metadata under qc-x.",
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
                "input": "outdir"
              },
              {
                "input": "matrix_tsv"
              },
              {
                "input": "layer"
              },
              {
                "input": "use_raw"
              },
              {
                "input": "prefix"
              },
              {
                "input": "boost_rate"
              },
              {
                "input": "n_components"
              },
              {
                "input": "n_top_var_genes"
              },
              {
                "input": "replace"
              },
              {
                "input": "clustering_algorithm"
              },
              {
                "input": "n_iters"
              },
              {
                "input": "pseudocount"
              },
              {
                "input": "random_state"
              },
              {
                "input": "standard_scaling"
              },
              {
                "input": "n_jobs"
              },
              {
                "input": "p_thresh"
              },
              {
                "input": "voter_thresh"
              },
              {
                "input": "no_plot"
              },
              {
                "input": "no_h5ad"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use X when it already contains raw counts. Leave the layer selector and raw switch inactive. The minimal example lets the helper choose its defaults and writes the score TSV, H5AD, two PDF plots and metadata under qc-x.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-x"
                  }
                ]
              },
              {
                "key": "resampling",
                "doc": "Reuse synthetic parents and request a larger synthetic fraction. Read the requested fraction from the run manifest.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-x"
                  },
                  {
                    "ref": {
                      "input": "n_components"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_top_var_genes"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "n_iters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "random_state"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "n_jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "replace"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "boost_rate"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "pseudocount"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "sampleA"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-h5ad-x",
                "severity": "error",
                "assert": {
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
                        "input": "outdir"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "use_raw"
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
                              "input": "layer"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "layer"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "scores",
              "annotations",
              "plots",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "h5ad-layer",
            "label": "Score a named counts layer",
            "doc": "Choose this form when X holds a different representation and a named layer contains raw counts. The layer key must exist. The annotated file preserves the input object and adds cell results.",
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
                "input": "layer"
              },
              {
                "input": "outdir"
              },
              {
                "input": "matrix_tsv"
              },
              {
                "input": "use_raw"
              },
              {
                "input": "prefix"
              },
              {
                "input": "boost_rate"
              },
              {
                "input": "n_components"
              },
              {
                "input": "n_top_var_genes"
              },
              {
                "input": "replace"
              },
              {
                "input": "clustering_algorithm"
              },
              {
                "input": "n_iters"
              },
              {
                "input": "pseudocount"
              },
              {
                "input": "random_state"
              },
              {
                "input": "standard_scaling"
              },
              {
                "input": "n_jobs"
              },
              {
                "input": "p_thresh"
              },
              {
                "input": "voter_thresh"
              },
              {
                "input": "no_plot"
              },
              {
                "input": "no_h5ad"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "layer"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose this form when X holds a different representation and a named layer contains raw counts. The layer key must exist. The annotated file preserves the input object and adds cell results.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "layer"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-layer"
                  }
                ]
              },
              {
                "key": "vote",
                "doc": "Fit twice with standard scaling and adjusted voting thresholds. Omit the plots and keep the annotated H5AD.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "layer"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-layer"
                  },
                  {
                    "ref": {
                      "input": "n_components"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_top_var_genes"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "n_iters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "random_state"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "n_jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "standard_scaling"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "p_thresh"
                    },
                    "value": 1e-10
                  },
                  {
                    "ref": {
                      "input": "voter_thresh"
                    },
                    "value": 0.75
                  },
                  {
                    "ref": {
                      "input": "no_plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-h5ad-layer",
                "severity": "error",
                "assert": {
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
                        "input": "outdir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "layer"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "layer"
                      },
                      "value": ""
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "use_raw"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "scores",
              "annotations",
              "plots",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "h5ad-raw",
            "label": "Score the AnnData raw slot",
            "doc": "Read adata.raw.X. The raw snapshot may contain more genes than the current feature axis. The output manifest and annotated H5AD report the original object's feature count.",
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
                "input": "use_raw"
              },
              {
                "input": "outdir"
              },
              {
                "input": "matrix_tsv"
              },
              {
                "input": "layer"
              },
              {
                "input": "prefix"
              },
              {
                "input": "boost_rate"
              },
              {
                "input": "n_components"
              },
              {
                "input": "n_top_var_genes"
              },
              {
                "input": "replace"
              },
              {
                "input": "clustering_algorithm"
              },
              {
                "input": "n_iters"
              },
              {
                "input": "pseudocount"
              },
              {
                "input": "random_state"
              },
              {
                "input": "standard_scaling"
              },
              {
                "input": "n_jobs"
              },
              {
                "input": "p_thresh"
              },
              {
                "input": "voter_thresh"
              },
              {
                "input": "no_plot"
              },
              {
                "input": "no_h5ad"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "use_raw"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read adata.raw.X. The raw snapshot may contain more genes than the current feature axis. The output manifest and annotated H5AD report the original object's feature count.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "use_raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-raw"
                  }
                ]
              },
              {
                "key": "precedence",
                "doc": "The raw slot takes precedence over this layer name, even when that layer is absent.",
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
                      "location": "sample.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "use_raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-raw"
                  },
                  {
                    "ref": {
                      "input": "n_components"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_top_var_genes"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "n_iters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "random_state"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "n_jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "layer"
                    },
                    "value": "unused-layer"
                  },
                  {
                    "ref": {
                      "input": "no_plot"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-h5ad-raw",
                "severity": "error",
                "assert": {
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
                        "input": "outdir"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "use_raw"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "scores",
              "annotations",
              "plots",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "dense-tsv",
            "label": "Score a dense cell-by-gene table",
            "doc": "Supply a numeric TSV with gene names in the header and cell IDs in column one. Layer and raw-slot switches have no effect. The helper constructs an AnnData object for the table, then writes the selected outputs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix_tsv"
              },
              {
                "input": "outdir"
              },
              {
                "input": "h5ad"
              },
              {
                "input": "layer"
              },
              {
                "input": "use_raw"
              },
              {
                "input": "prefix"
              },
              {
                "input": "boost_rate"
              },
              {
                "input": "n_components"
              },
              {
                "input": "n_top_var_genes"
              },
              {
                "input": "replace"
              },
              {
                "input": "clustering_algorithm"
              },
              {
                "input": "n_iters"
              },
              {
                "input": "pseudocount"
              },
              {
                "input": "random_state"
              },
              {
                "input": "standard_scaling"
              },
              {
                "input": "n_jobs"
              },
              {
                "input": "p_thresh"
              },
              {
                "input": "voter_thresh"
              },
              {
                "input": "no_plot"
              },
              {
                "input": "no_h5ad"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "matrix_tsv"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a numeric TSV with gene names in the header and cell IDs in column one. Layer and raw-slot switches have no effect. The helper constructs an AnnData object for the table, then writes the selected outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_tsv"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-table"
                  }
                ]
              },
              {
                "key": "one-fit",
                "doc": "Request one fit and retain a score TSV with the suggested cluster-fraction cutoff, versions and manifest.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_tsv"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-table"
                  },
                  {
                    "ref": {
                      "input": "n_components"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_top_var_genes"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "n_iters"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "random_state"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "n_jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "no_plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_h5ad"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "one"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "phenograph-amd64",
                "doc": "Select PhenoGraph on the tested linux/amd64 release. The same fixture did not return scores on the arm64 image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix_tsv"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "qc-table"
                  },
                  {
                    "ref": {
                      "input": "n_components"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "n_top_var_genes"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "n_iters"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "random_state"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "n_jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "clustering_algorithm"
                    },
                    "value": "phenograph"
                  },
                  {
                    "ref": {
                      "input": "no_plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_h5ad"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dense-tsv",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_tsv"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "outdir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
                  "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory",
              "scores",
              "annotations",
              "plots",
              "metadata"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Verbose classifier messages may use standard output. Read per-cell results from the named TSV in the result directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and error messages in capture.stderr; check the process exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "The helper creates the named directory and its parents before loading the counts. Use a fresh relative subdirectory within the CWL working directory. Previously written files are not cleaned, and an interrupted run can leave partial results.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "scores",
            "label": "Per-cell calls and scores",
            "doc": "<prefix>.doublet_scores.tsv has one row per input cell. Match cell_id to the original cell IDs. doubletdetection_score is the negative mean natural log enrichment p-value. For finite predictions, predicted_doublet is the Boolean call and doubletdetection_label is 0 or 1. The helper casts the classifier labels to integers before converting them to Boolean. Inspect missing scores or voting fractions and labels outside 0 and 1 before interpreting a call. Multi-fit runs add voting_average. A one-fit run writes suggested_score_cutoff on the scale of the cluster synthetic fraction.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ]
          },
          {
            "key": "annotations",
            "label": "Annotated AnnData",
            "doc": "<prefix>.annotated.h5ad retains the input AnnData shape, or the new shape constructed from the TSV. obs receives doubletdetection_score, doubletdetection_predicted_doublet, doubletdetection_label and doubletdetection_voting_average when available.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "no_h5ad"
                }
              }
            }
          },
          {
            "key": "plots",
            "label": "Convergence and threshold plots",
            "doc": "<prefix>.convergence.png and <prefix>.threshold.png contain PDF pages in this release. Open them with a PDF-capable viewer. The first plots positive cells by iteration; the second plots call counts across thresholds.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "no_plot"
                }
              }
            }
          },
          {
            "key": "metadata",
            "label": "Run settings and component versions",
            "doc": "Read run.manifest.json for input_source, cell count, original AnnData gene count and the requested fit parameters. versions.tsv lists the library versions. These two filenames are shared by runs with different prefixes in the same directory.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/package/docker/doubletdetection_run.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/source/upstream/doubletdetection/doubletdetection.py",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/arm64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/amd64-01/result.json",
              "../../../../../../logs/bio/tools/doubletdetection/4.3.0.post1-r1/rev-1/plot-format-01/result.json"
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
