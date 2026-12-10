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
  "taffish:entryBasis": "The tagged TAFFISH launcher provides host help, packaging identity and compile preview. The installed CellTypist 1.7.1 distribution exposes one console script, celltypist. It provides prediction, grouping, result export and model queries. Python and the inherited runtime are separate software.",
  "taffish:app": {
    "repository": "https://github.com/taffish/celltypist",
    "name": "celltypist",
    "version": "1.7.1-r1",
    "command": "taf-celltypist"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a CellTypist task",
      "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information.",
      "baseCommand": [
        "taf-celltypist",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information.",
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
          "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics are written to stderr when present."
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
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Observed this tagged launcher query or compilation."
          ],
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#celltypist"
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
            "label": "Choose a CellTypist task",
            "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information.",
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
                "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information.",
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
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH wrapper's usage. Choose celltypist to annotate a matrix, vote on groups, export results, or inspect the model cache. Choose packaging version or compile preview for wrapper information.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics are written to stderr when present.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/help/stdout"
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
      "label": "Identify the packaged release",
      "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release.",
      "baseCommand": [
        "taf-celltypist",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release.",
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
          "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics are written to stderr when present."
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
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Observed this tagged launcher query or compilation."
          ],
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/version/stdout"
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
            "label": "Identify the packaged release",
            "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release.",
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
                "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release.",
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
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the package version and repository to stdout. The native celltypist command exposes its help but has no --version option in this release.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics are written to stderr when present.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/version/stdout"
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
      "label": "Preview the default launcher command",
      "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help.",
      "baseCommand": [
        "taf-celltypist",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help.",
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
          "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host diagnostics are written to stderr when present."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Only the default preview is bound here. Use the terminal to append a populated native command to --compile."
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
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Observed this tagged launcher query or compilation."
          ],
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/docker-default/stdout"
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
            "label": "Preview the default launcher command",
            "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help.",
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
                "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help.",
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
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the default native command. To preview a populated invocation from the terminal, append its arguments after --compile, for example --compile celltypist --help.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host diagnostics are written to stderr when present.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/host-01/docker-default/stdout"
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
      "id": "#celltypist",
      "class": "CommandLineTool",
      "label": "Annotate expression data or manage the model cache",
      "doc": "Choose a normalized AnnData file, labelled raw counts, or a Matrix Market matrix with ordered identifiers. A compatible local model works without a model cache. The default or a named pretrained model needs external resources. Choose a separate model query to inspect or refresh the cache.",
      "baseCommand": [
        "taf-celltypist",
        "celltypist"
      ],
      "inputs": [
        {
          "id": "h5ad",
          "label": "Normalized AnnData",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--indata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate cells in an existing AnnData object. The row names identify cells and the variable names identify gene symbols.\nValue: A .h5ad file with cells in rows and all expressed genes in columns. Supply log1p of expression normalized to 10,000 counts per cell.\nIf omitted: Use the count-table or Matrix Market field instead for annotation. Help and model queries need no expression data.\nConditions: The first 1,000 rows of .X are range-checked. A negative value or a value above 9.22 there makes the loader try .raw.X. If neither representation is usable the run fails. A first-cell total differing from 10,000 by more than one after expm1 also produces a warning. At least one symbol must match the model.\nExample: query.h5ad supplies four normalized cells. fallback.h5ad has usable normalized .raw.X.",
          "taffish:cli": {
            "origin": "local",
            "long": "--indata",
            "short": "-i"
          }
        },
        {
          "id": "table",
          "label": "Delimited count table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--indata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate cells from a labelled raw-count matrix. The reader normalizes each cell to 10,000 and applies log1p.\nValue: A .csv, .txt, .tsv or .tab table with cell IDs as row names and gene symbols as column names in the usual orientation.\nIf omitted: Supply AnnData or a Matrix Market matrix for annotation, or omit the data for a query.\nConditions: A genes-by-cells file can be explicitly transposed. The loader also attempts orientation detection. At least one model feature must match.\nExample: counts.csv contains four cells by six genes. genes_by_cells.csv uses the transpose switch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--indata",
            "short": "-i"
          }
        },
        {
          "id": "mtx",
          "label": "Matrix Market counts",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--indata",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate a sparse raw-count matrix, supplying its missing identifiers separately.\nValue: A .mtx or .mtx.gz Matrix Market file. After an explicit transpose, its rows represent cells and columns genes.\nIf omitted: Supply a labelled count table or AnnData for annotation, or omit the data for a query.\nConditions: Supply both ordered name files. Their lengths must match the dimensions after the requested transpose. Normalization and symbol matching follow the count-table path.\nExample: counts.mtx uses genes.txt and cells.txt. transposed.mtx.gz uses both files and the transpose switch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--indata",
            "short": "-i"
          }
        },
        {
          "id": "model_file",
          "label": "Local CellTypist model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the supplied classifier and scaler from a staged file so its weights can be fixed for this run.\nValue: A trusted CellTypist .pkl model compatible with this runtime. The wrapper must be able to read the staged file.\nIf omitted: Use a cached model name, or let the external model index select its default.\nConditions: Use an absolute or slash-containing path in a terminal. A bare local filename can trigger cache lookup and downloading even when the file exists in the current directory. The wrapper includes no pretrained weights.\nExample: local.pkl is the artificial three-class model. The File binding passes the staged path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model",
            "short": "-m"
          }
        },
        {
          "id": "model_name",
          "label": "Cached model filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select installed weights by their exact name in the model cache.\nValue: A filename including .pkl, with no slash, such as fixture.pkl. Set CELLTYPIST_FOLDER to the persistent cache root when appropriate.\nIf omitted: A supplied model File is used, otherwise the model index selects a default.\nConditions: The cache directory is CELLTYPIST_FOLDER/data/models or ~/.celltypist/data/models. Listing metadata does not guarantee that weights are installed. A cache with no weight files can trigger a download.\nExample: fixture.pkl selects the weights installed under that name in the isolated example cache.",
          "taffish:cli": {
            "origin": "local",
            "long": "--model",
            "short": "-m"
          }
        },
        {
          "id": "transpose",
          "label": "Transpose a count matrix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--transpose-input"
          },
          "doc": "Purpose: Swap rows and columns before checking Matrix Market identifiers or detecting count-table orientation.\nValue: A switch taking no value.\nIf omitted: Interpret count data initially as cells by genes. The count reader may still detect genes by cells and transpose.\nConditions: Applies to raw matrix inputs. H5AD retains its stored orientation. The additional heuristic considers at least 100,000 columns, a first column identifier of at least 30 characters, or common gene symbols in row names.\nExample: Enable --transpose-input for genes_by_cells.csv or the genes-by-cells transposed.mtx.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--transpose-input"
          }
        },
        {
          "id": "genes",
          "label": "Matrix Market gene symbols",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--gene-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Name the model features corresponding to matrix columns after any explicit transpose.\nValue: A headerless file with one gene symbol per line in matrix order. The reader uses the first comma-separated field.\nIf omitted: Optional for a labelled table or AnnData. A Matrix Market run requires this and the cell file.\nConditions: The number of names must equal the number of columns. A multi-column tab-delimited features file needs its symbol column prepared separately.\nExample: genes.txt has one symbol for each of the six columns of counts.mtx.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene-file",
            "short": "-gf"
          }
        },
        {
          "id": "cells",
          "label": "Matrix Market cell identifiers",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--cell-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Name matrix rows after any explicit transpose and preserve their order in the result tables.\nValue: A headerless file with one cell ID per line in row order. The reader uses the first comma-separated field.\nIf omitted: Optional for a labelled table or AnnData. A Matrix Market run requires this and the gene file.\nConditions: Use as many IDs as cells. IDs from another order can label the wrong rows even if the counts match.\nExample: cells.txt supplies four cell IDs for counts.mtx.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cell-file",
            "short": "-cf"
          }
        },
        {
          "id": "mode",
          "label": "Cell label assignment",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "best_match",
                "prob_match"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--mode"
          },
          "doc": "Purpose: Choose how a model score becomes a cell label.\nValue: best_match selects the largest decision score for each cell. prob_match joins every class whose raw sigmoid probability exceeds the cutoff, in model class order, separated by |.\nIf omitted: The program selects best_match.\nConditions: Inspect probability_matrix.csv or the Probability Matrix worksheet for the original probabilities. With no passing label, the intended Unassigned string can be shortened to the current array width. The fixed fixture produced Unass and U.\nExample: prob_match applies the probability cutoff. best_match gives one class per cell.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-mo"
          }
        },
        {
          "id": "threshold",
          "label": "Per-class probability cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--p-thres"
          },
          "doc": "Purpose: In prob_match mode, retain classes whose individual probability is strictly greater than this value.\nValue: A numerical cutoff applied to each class's sigmoid probability. The parser also accepts values outside zero to one. A probability equal to the cutoff does not pass.\nIf omitted: Use 0.5 in prob_match mode.\nConditions: Ignored in best_match. For three or more classes the sigmoid probabilities need not sum to one. Inspect the raw matrix when the predicted label is short or empty of matching classes.\nExample: 1.0 selected no classes in the fixture. 0.0 selected alpha, beta and gamma.",
          "taffish:cli": {
            "origin": "local",
            "long": "--p-thres",
            "short": "-ps"
          }
        },
        {
          "id": "vote",
          "label": "Vote within subclusters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--majority-voting"
          },
          "doc": "Purpose: Add a group-level label determined by the most frequent predicted label in each group.\nValue: A switch taking no value.\nIf omitted: Return the individual predicted labels without computing over-clustering or group votes.\nConditions: Voting runs only for more than 50 cells. At 50 or fewer even an explicitly supplied grouping input is ignored after classification.\nExample: Enable --majority-voting with cells52.h5ad and its pool column.",
          "taffish:cli": {
            "origin": "local",
            "long": "--majority-voting"
          }
        },
        {
          "id": "cluster_key",
          "label": "Grouping column or automatic clustering",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--over-clustering",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use a named AnnData observation column to group cells, or request automatic over-clustering.\nValue: An observation metadata column name or the literal auto. For an external one-label-per-cell file use the grouping-file field.\nIf omitted: When voting runs, the program chooses automatic clustering based on dataset size.\nConditions: Effective only during voting for more than 50 cells. A column name takes precedence over a same-named file. A missing column is interpreted as a file path. Automatic clustering can reuse an existing neighbor graph.\nExample: pool uses the existing column of cells52.h5ad. auto requests automatic grouping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--over-clustering",
            "short": "-oc"
          }
        },
        {
          "id": "cluster_file",
          "label": "Ordered grouping labels",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--over-clustering",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Apply group assignments from a separate text file when calculating majority votes.\nValue: A plain text file with exactly one group label per cell, in input order. Each line is stripped.\nIf omitted: A selected metadata column is used, otherwise voting can compute groups automatically.\nConditions: Requires more than 50 cells and majority voting for the assignments to affect predictions. The reader matches lines by order, without joining on cell IDs.\nExample: clusters.txt contains 52 lines in the row order of cells52.h5ad.",
          "taffish:cli": {
            "origin": "local",
            "long": "--over-clustering",
            "short": "-oc"
          }
        },
        {
          "id": "gpu",
          "label": "Request GPU over-clustering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--use-GPU"
          },
          "doc": "Purpose: Ask the automatic over-clustering step to use rapids_singlecell.\nValue: A switch taking no value.\nIf omitted: Use CPU over-clustering if automatic grouping is needed.\nConditions: Only the automatic grouping step uses this request. The pinned ARM64 release lacks rapids_singlecell and reports a fallback to CPU.\nExample: Enable --use-GPU with automatic majority voting to observe the CPU fallback in this release.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-GPU"
          }
        },
        {
          "id": "min_prop",
          "label": "Minimum support for the group label",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--min-prop"
          },
          "doc": "Purpose: Compare the winning label's share of cells within each group with a minimum proportion.\nValue: A numeric proportion, normally between 0 and 1. At equality the winning label is retained. A share below the cutoff produces Heterogeneous.\nIf omitted: Use zero and retain the most frequent label when voting runs.\nConditions: This threshold applies to label counts after per-cell prediction. Without voting or with at most 50 cells it has no effect.\nExample: 0.51 assigns Heterogeneous to an evenly split group of 52 cells, while 0.5 retains the first tied label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-prop",
            "short": "-mp"
          }
        },
        {
          "id": "outdir",
          "label": "Existing writable output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory in which the native program creates result tables and optional plots.\nValue: A path visible to and writable by the wrapper. A relative path is relative to the execution directory.\nIf omitted: Write to the current working directory.\nConditions: The specified directory must already exist. Output names can overwrite an earlier run. For a CWL job, use its working directory or arrange writable storage explicitly.\nExample: . uses the current job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir",
            "short": "-o"
          }
        },
        {
          "id": "prefix",
          "label": "Output filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Prepend text to all generated table, workbook and plot filenames.\nValue: A literal filename prefix. Include any required separator in the text.\nIf omitted: Write the unprefixed names.\nConditions: The prefix does not create directories. Existing files with the same names can be replaced. Unrelated files or outputs from other modes can persist.\nExample: demo_ produces demo_annotation_result.xlsx in spreadsheet mode.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix",
            "short": "-p"
          }
        },
        {
          "id": "xlsx",
          "label": "Write one Excel workbook",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--xlsx"
          },
          "doc": "Purpose: Write the labels, decisions and raw probabilities as three named worksheets in one workbook.\nValue: A switch taking no value.\nIf omitted: Write predicted_labels.csv, decision_matrix.csv and probability_matrix.csv separately.\nConditions: Applies during annotation. Optional plots can still be written alongside the workbook.\nExample: Enable --xlsx with prefix demo_ to get demo_annotation_result.xlsx.",
          "taffish:cli": {
            "origin": "local",
            "long": "--xlsx"
          }
        },
        {
          "id": "plot",
          "label": "Write embedding plots",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--plot-results"
          },
          "doc": "Purpose: Write a label PDF and a two-panel PDF showing decision score and probability for each model class on the embedding.\nValue: A switch taking no value.\nIf omitted: Write the prediction tables without generating figures.\nConditions: The program writes tables before plotting. It reuses X_umap or constructs an embedding when supported by the data. Inspect both the exit status and generated files if plotting fails.\nExample: Enable --plot-results on query.h5ad, which includes X_umap. Prefix fig_ identifies its PDFs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot-results"
          }
        },
        {
          "id": "update",
          "label": "Refresh external model files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--update-models"
          },
          "doc": "Purpose: Download a current index and attempt to replace each weight file listed in it, then exit.\nValue: A switch taking no value.\nIf omitted: Continue with model listing or annotation as requested.\nConditions: Requires a writable persistent cache and access to the remote resources. This action takes priority over --show-models and annotation. An index fetch failure is fatal. An individual weight download failure is logged and can leave an incomplete cache with exit code zero.\nExample: Enable --update-models explicitly for a cache refresh. Inspect stderr and the files in data/models.",
          "taffish:cli": {
            "origin": "local",
            "long": "--update-models"
          }
        },
        {
          "id": "show",
          "label": "List model descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--show-models"
          },
          "doc": "Purpose: Read the external index and report its filenames and descriptions to the logger, then exit.\nValue: A switch taking no value.\nIf omitted: Continue with annotation unless a refresh was requested.\nConditions: An existing models.json enables offline listing. A missing index can trigger a fetch. The list can include weights absent from this cache.\nExample: Enable --show-models for the example cache, which lists both fixture.pkl and a metadata-only entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--show-models"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress banner and configuration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Skip the banner and the printed parameter configuration during annotation.\nValue: A switch taking no value.\nIf omitted: Print the banner and the configuration along with ordinary diagnostics.\nConditions: Progress, warnings and errors can still go to stderr. Model queries precede this switch's banner logic.\nExample: Enable --quiet when annotating query.h5ad and keep stderr for progress or errors.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "help",
          "label": "Read native command help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--help"
          },
          "doc": "Purpose: Print Click's option reference for the installed CellTypist console program and exit.\nValue: A switch taking no value.\nIf omitted: The program evaluates other requested options.\nConditions: Use the explicit celltypist command in the wrapper to reach native help. The host owns its own help and version queries.\nExample: taf-celltypist celltypist --help prints the release's native option reference.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help prints to stdout. Annotation writes its results to files. Some invalid model and output-directory messages start on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "label_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Per-cell predictions as CSV when spreadsheet mode is off.",
          "doc": "Per-cell predictions as CSV when spreadsheet mode is off.",
          "outputBinding": {
            "glob": [
              "*predicted_labels.csv",
              "*/*predicted_labels.csv"
            ]
          }
        },
        {
          "id": "score_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "The per-class score and probability CSV files.",
          "doc": "The per-class score and probability CSV files.",
          "outputBinding": {
            "glob": [
              "*decision_matrix.csv",
              "*/*decision_matrix.csv",
              "*probability_matrix.csv",
              "*/*probability_matrix.csv"
            ]
          }
        },
        {
          "id": "workbooks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Combined workbook when spreadsheet mode is enabled.",
          "doc": "Combined workbook when spreadsheet mode is enabled.",
          "outputBinding": {
            "glob": [
              "*annotation_result.xlsx",
              "*/*annotation_result.xlsx"
            ]
          }
        },
        {
          "id": "plot_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "PDFs written under the chosen prefix when plotting is enabled.",
          "doc": "PDFs written under the chosen prefix when plotting is enabled.",
          "outputBinding": {
            "glob": [
              "*.pdf",
              "*/*.pdf"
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
          "doc": "Native help prints to stdout. Annotation writes its results to files. Some invalid model and output-directory messages start on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, model listings, ordinary warnings and exceptions can appear on stderr. --quiet suppresses the banner and configuration. Individual weight download failures can be logged even with exit status zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The collector covers matching non-hidden paths in the CWL work directory and one direct subdirectory. A reused directory may also contain older matches. External/nested paths and the model cache must be inspected separately. Stderr is in the execution log."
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
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Installed CellTypist under the fixed ARM64 image on synthetic counts and original model weights. Checked scores, labels, voting, files, offline cache operations and expected failures."
          ],
          "evidence": "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json"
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
                "input": "h5ad"
              },
              {
                "input": "table"
              },
              {
                "input": "mtx"
              },
              {
                "input": "model_file"
              },
              {
                "input": "model_name"
              },
              {
                "input": "transpose"
              },
              {
                "input": "genes"
              },
              {
                "input": "cells"
              },
              {
                "input": "mode"
              },
              {
                "input": "threshold"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_key"
              },
              {
                "input": "cluster_file"
              },
              {
                "input": "gpu"
              },
              {
                "input": "min_prop"
              },
              {
                "input": "outdir"
              },
              {
                "input": "prefix"
              },
              {
                "input": "xlsx"
              },
              {
                "input": "plot"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              },
              {
                "input": "quiet"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "expression-input",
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
                    "input": "table"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mtx"
                  }
                }
              ]
            },
            "doc": "Provide an expression file for annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "h5ad-or-table",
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
                      "input": "table"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this native option. The fields would otherwise supply the same option twice.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "h5ad-or-mtx",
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
                      "input": "mtx"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this native option. The fields would otherwise supply the same option twice.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "table-or-mtx",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "table"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "mtx"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this native option. The fields would otherwise supply the same option twice.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "model_file-or-model_name",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_name"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this native option. The fields would otherwise supply the same option twice.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cluster_key-or-cluster_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cluster_key"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cluster_file"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of this native option. The fields would otherwise supply the same option twice.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "mtx-genes",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "genes"
              }
            },
            "doc": "Supply both ordered name files when annotating Matrix Market input.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ],
            "when": {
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
                              "input": "update"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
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
                              "input": "show"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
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
                    "input": "mtx"
                  }
                }
              ]
            }
          },
          {
            "key": "mtx-cells",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cells"
              }
            },
            "doc": "Supply both ordered name files when annotating Matrix Market input.",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ],
            "when": {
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
                              "input": "update"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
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
                              "input": "show"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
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
                    "input": "mtx"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the native option reference",
            "doc": "Pass --help to the explicit native command. No expression data or model is read. The option reference goes to stdout.",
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
                "doc": "Pass --help to the explicit native command. No expression data or model is read. The option reference goes to stdout.",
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
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "list-models",
            "label": "List the model index",
            "doc": "Supply --show-models with an existing model index for offline use. Filenames and descriptions go to stderr. The listing may include models with no local weights.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "show"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              }
            ],
            "common": [
              {
                "input": "show"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply --show-models with an existing model index for offline use. Filenames and descriptions go to stderr. The listing may include models with no local weights.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "show"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list-models",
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
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "update"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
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
                            "input": "show"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "refresh-models",
            "label": "Refresh the model cache",
            "doc": "Explicitly fetch the remote model index and its weight files into a writable cache, then inspect filenames and stderr. This action normally needs network access. The fixed package has no offline download source.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "update"
              },
              {
                "input": "show"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "update"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Explicitly fetch the remote model index and its weight files into a writable cache, then inspect filenames and stderr. This action normally needs network access. The fixed package has no offline download source.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "update"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "priority",
                "doc": "If both switches are given the refresh runs and exits before listing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "update"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "show"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refresh-models",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "update"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "cache"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "anndata",
            "label": "Annotate normalized AnnData with a local model",
            "doc": "Supply log1p-normalized cells by genes and a compatible model File. Inspect the three CSV tables in the current directory.",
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
                "input": "model_file"
              },
              {
                "input": "quiet"
              },
              {
                "input": "outdir"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply log1p-normalized cells by genes and a compatible model File. Inspect the three CSV tables in the current directory.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  }
                ]
              },
              {
                "key": "raw-fallback",
                "doc": "The test object's .X fails the range check and its .raw.X contains normalized expression.",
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
                      "location": "fallback.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Write the ordinary three tables in the current directory, suppressing the banner and configuration.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-anndata",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "table",
            "label": "Annotate labelled raw counts",
            "doc": "Supply labelled cells-by-genes raw counts and a local model. The reader normalizes each row to 10,000 and applies log1p. Read the output CSVs in row order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "table"
              },
              {
                "input": "model_file"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              },
              {
                "input": "transpose"
              }
            ],
            "common": [
              {
                "input": "table"
              },
              {
                "input": "model_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply labelled cells-by-genes raw counts and a local model. The reader normalizes each row to 10,000 and applies log1p. Read the output CSVs in row order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  }
                ]
              },
              {
                "key": "tsv",
                "doc": "Read the tab-delimited counterpart of the same matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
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
                              "input": "transpose"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "transpose"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "transpose-table",
            "label": "Annotate a genes-by-cells table",
            "doc": "Supply the genes-by-cells table, request its transpose and supply a local model. The label table should be indexed by cells.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "table"
              },
              {
                "input": "model_file"
              },
              {
                "input": "transpose"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "table"
              },
              {
                "input": "model_file"
              },
              {
                "input": "transpose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the genes-by-cells table, request its transpose and supply a local model. The label table should be indexed by cells.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes_by_cells.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "transpose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transpose-table",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "table"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "transpose"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "transpose"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "matrix-market",
            "label": "Annotate Matrix Market counts",
            "doc": "Supply sparse counts, both ordered headerless name files and a local model. For a genes-by-cells file request its transpose before checking the number of names.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mtx"
              },
              {
                "input": "genes"
              },
              {
                "input": "cells"
              },
              {
                "input": "model_file"
              },
              {
                "input": "transpose"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "mtx"
              },
              {
                "input": "genes"
              },
              {
                "input": "cells"
              },
              {
                "input": "model_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply sparse counts, both ordered headerless name files and a local model. For a genes-by-cells file request its transpose before checking the number of names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mtx"
                    },
                    "value": {
                      "class": "File",
                      "location": "counts.mtx"
                    }
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cells"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  }
                ]
              },
              {
                "key": "compressed-transpose",
                "doc": "Read the compressed genes-by-cells matrix with both identifier files in final order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mtx"
                    },
                    "value": {
                      "class": "File",
                      "location": "transposed.mtx.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "cells"
                    },
                    "value": {
                      "class": "File",
                      "location": "cells.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "transpose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matrix-market",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "mtx"
                      }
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
                        "input": "cells"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "cached-name",
            "label": "Annotate with a named cached model",
            "doc": "Provide normalized expression and the exact filename of already installed weights in the private cache. The example uses a synthetic model named fixture.pkl.",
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
                "input": "model_name"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide normalized expression and the exact filename of already installed weights in the private cache. The example uses a synthetic model named fixture.pkl.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_name"
                    },
                    "value": "fixture.pkl"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cached-name",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "cached-default",
            "label": "Annotate with the cache default",
            "doc": "Supply normalized expression and an initialized cache containing the index and its default weights. The first entry marked default is used, or the first index entry if none is marked.",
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
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              },
              {
                "input": "model_name"
              },
              {
                "input": "model_file"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply normalized expression and an initialized cache containing the index and its default weights. The first entry marked default is used, or the first index entry if none is marked.",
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
                      "location": "query.h5ad"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cached-default",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "model_name"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "model_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "probability-match",
            "label": "Assign all classes above a threshold",
            "doc": "Use a local model and select prob_match. Read the probability matrix to see exactly which classes exceed the threshold, including rows with no matches. The result label can be truncated when no class passes.",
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
                "input": "model_file"
              },
              {
                "input": "mode"
              },
              {
                "input": "threshold"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a local model and select prob_match. Read the probability matrix to see exactly which classes exceed the threshold, including rows with no matches. The result label can be truncated when no class passes.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "prob_match"
                  }
                ]
              },
              {
                "key": "all",
                "doc": "All fixture probabilities exceed zero.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "prob_match"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.0
                  }
                ]
              },
              {
                "key": "none",
                "doc": "No fixture probability exceeds one. The observed missing-class label is U.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "prob_match"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-probability-match",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "prob_match"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "best-score",
            "label": "Select the highest-scoring class",
            "doc": "Choose best_match to select the highest decision score for each cell. Check decision_matrix.csv to identify its column.",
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
                "input": "model_file"
              },
              {
                "input": "mode"
              },
              {
                "input": "threshold"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose best_match to select the highest decision score for each cell. Check decision_matrix.csv to identify its column.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "best_match"
                  }
                ]
              },
              {
                "key": "ignored-cutoff",
                "doc": "The cutoff has no effect on the highest-score strategy.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "best_match"
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-best-score",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "best_match"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "vote-column",
            "label": "Vote using an observation column",
            "doc": "Supply more than 50 cells, a model and a grouping column in AnnData. Within each group the most frequent per-cell label wins. Compare predicted_labels and majority_voting in the label table.",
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
                "input": "model_file"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_key"
              },
              {
                "input": "min_prop"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_key"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply more than 50 cells, a model and a grouping column in AnnData. Within each group the most frequent per-cell label wins. Compare predicted_labels and majority_voting in the label table.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster_key"
                    },
                    "value": "pool"
                  }
                ]
              },
              {
                "key": "equal-share",
                "doc": "A 50 percent share passes min_prop=0.5 in the equally split fixture.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster_key"
                    },
                    "value": "pool"
                  },
                  {
                    "ref": {
                      "input": "min_prop"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-vote-column",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "vote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "vote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cluster_key"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "cluster_key"
                        },
                        "value": "auto"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "vote-file",
            "label": "Vote using one grouping label per cell",
            "doc": "Supply a plain text file aligned to the rows of the input matrix, more than 50 cells and a model. Count per-cell predictions per group and inspect the added columns.",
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
                "input": "model_file"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_file"
              },
              {
                "input": "min_prop"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a plain text file aligned to the rows of the input matrix, more than 50 cells and a model. Count per-cell predictions per group and inspect the added columns.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "clusters.txt"
                    }
                  }
                ]
              },
              {
                "key": "heterogeneous",
                "doc": "A 50 percent share falls below 0.51 and yields Heterogeneous.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "clusters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_prop"
                    },
                    "value": 0.51
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-vote-file",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "vote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "vote"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cluster_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "vote-auto",
            "label": "Vote using automatic over-clustering",
            "doc": "Supply more than 50 cells and their model and request voting. With no group assignments, the program uses an existing graph or constructs one and clusters it. Read the label table for the actual groups.",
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
                "input": "model_file"
              },
              {
                "input": "vote"
              },
              {
                "input": "cluster_key"
              },
              {
                "input": "gpu"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              },
              {
                "input": "cluster_file"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "vote"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply more than 50 cells and their model and request voting. With no group assignments, the program uses an existing graph or constructs one and clusters it. Read the label table for the actual groups.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cpu-fallback",
                "doc": "Request automatic grouping on the fixture graph. This image reports that the optional GPU backend is absent and continues on CPU.",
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
                      "location": "cells52.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "vote"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster_key"
                    },
                    "value": "auto"
                  },
                  {
                    "ref": {
                      "input": "gpu"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-vote-auto",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "vote"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "vote"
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
                          "input": "cluster_file"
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
                              "input": "cluster_key"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cluster_key"
                          },
                          "value": "auto"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "excel",
            "label": "Export the three tables as a workbook",
            "doc": "Request a workbook with an existing output directory and a local model. Open the Predicted Labels, Decision Matrix and Probability Matrix worksheets.",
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
                "input": "model_file"
              },
              {
                "input": "xlsx"
              },
              {
                "input": "prefix"
              },
              {
                "input": "outdir"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "xlsx"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request a workbook with an existing output directory and a local model. Open the Predicted Labels, Decision Matrix and Probability Matrix worksheets.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "xlsx"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prefixed",
                "doc": "Collect demo_annotation_result.xlsx in the current work directory.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "xlsx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "demo_"
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "."
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-excel",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "xlsx"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "xlsx"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workbook",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "plots",
            "label": "Plot labels, decision scores and probabilities",
            "doc": "Supply an object with a usable embedding or enough data to build one. Read the label PDF and the score and probability panels in each class PDF alongside the prediction tables.",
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
                "input": "model_file"
              },
              {
                "input": "plot"
              },
              {
                "input": "prefix"
              },
              {
                "input": "help"
              },
              {
                "input": "update"
              },
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "h5ad"
              },
              {
                "input": "model_file"
              },
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an object with a usable embedding or enough data to build one. Read the label PDF and the score and probability panels in each class PDF alongside the prediction tables.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "prefixed",
                "doc": "Read fig_predicted_labels.pdf and one fig_ PDF per model class from the supplied UMAP.",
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
                      "location": "query.h5ad"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "local.pkl"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "fig_"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plots",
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
                                  "input": "update"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "update"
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
                                  "input": "show"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "show"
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
                        "input": "h5ad"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "plot"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "plot"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "plots",
              "labels",
              "matrices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help prints to stdout. Annotation writes its results to files. Some invalid model and output-directory messages start on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, model listings, ordinary warnings and exceptions can appear on stderr. --quiet suppresses the banner and configuration. Individual weight download failures can be logged even with exit status zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "labels",
            "label": "Per-cell labels",
            "doc": "Read the cell-indexed predicted_labels.csv or the Predicted Labels worksheet. Ordinary classification adds predicted_labels. Voting, when performed, also adds over_clustering and majority_voting. The CLI does not save an annotated H5AD.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "matrices",
            "label": "Per-class scores and probabilities",
            "doc": "decision_matrix.csv holds one decision score per cell and model class. probability_matrix.csv holds the sigmoid of each score. For multiclass models the row sum can differ from one. These are the two corresponding worksheets in spreadsheet mode. Voting leaves the underlying scores in place.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                          "input": "update"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "update"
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
                          "input": "show"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "show"
                      },
                      "value": false
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "workbook",
            "label": "Excel workbook",
            "doc": "The prefix plus annotation_result.xlsx contains Predicted Labels, Decision Matrix and Probability Matrix. The CSV files are omitted for this run.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ],
            "when": {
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
                              "input": "update"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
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
                              "input": "show"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
                          },
                          "value": false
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
                        "input": "xlsx"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "xlsx"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "plots",
            "label": "Embedding plots",
            "doc": "The prefix plus predicted_labels.pdf shows cell labels on the embedding. Each class PDF has two panels, decision score and probability. Voting can add group-label figures. A slash in a class name becomes an underscore in the filename. The CLI can leave complete tables and some PDFs after a later plotting failure.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
            ],
            "when": {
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
                              "input": "update"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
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
                              "input": "show"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
                          },
                          "value": false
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
                        "input": "plot"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "plot"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cache",
            "label": "Model cache",
            "doc": "Index metadata is in models.json and weights are individual .pkl files under data/models. The list reports index entries. After a refresh, compare each expected filename with the installed weights and inspect stderr for a failed download.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/command_line.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/classifier.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/models.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/source/installed/celltypist/annotate.py",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/celltypist/1.7.1-r1/rev-1/edges-01/result.json"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "show"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "show"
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
                            "input": "update"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "update"
                          },
                          "value": true
                        }
                      ]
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
    }
  ]
}
