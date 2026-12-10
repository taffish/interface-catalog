{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged bakta 1.12.1-r1 release supplies the launcher, the five Bakta programs, the four bakta_db subcommands and any Bakta-specific wrapper helpers shipped by this release. This descriptor contains 10 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bakta",
    "name": "bakta",
    "version": "1.12.1-r1",
    "command": "taf-bakta"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a packaged command or inspect TAFFISH",
      "doc": "Use bakta for a genome FASTA, bakta_proteins for protein FASTA records, bakta_io to regenerate exchange files from a stored genome JSON, or bakta_plot for figures from that JSON. Select bakta_db or a subcommand's help for database administration. First-token --help/--version refer to TAFFISH. A first bare filename is dispatched as an executable by command mode. Name bakta explicitly before a FASTA path. With option-leading native arguments the default upstream command is bakta. Use -- --help for upstream help.",
      "baseCommand": [
        "taf-bakta"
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
          "doc": "Purpose: Print the tagged launcher help and its command map.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Purpose: Print the launcher identity, release 1.12.1-r1, kind and repository.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "compile",
          "label": "Inspect the compiled default invocation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--compile"
          },
          "doc": "Purpose: Print the shell generated for the default Bakta container invocation without starting it.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --compile.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Unbounded command-mode/PATH and pipe arguments and other launcher administration switches are outside the three package queries."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
            "doc": "Print the tagged launcher help and its command map. Read stdout. No inputs are required.",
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
                "doc": "Print the tagged launcher help and its command map. Read stdout. No inputs are required.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Print the launcher identity, release 1.12.1-r1, kind and repository. Read stdout. No inputs are required.",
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
                "doc": "Print the launcher identity, release 1.12.1-r1, kind and repository. Read stdout. No inputs are required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "compile",
            "label": "Inspect the compiled default invocation",
            "doc": "Print the shell generated for the default Bakta container invocation without starting it. Read stdout. No inputs are required.",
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
                "doc": "Print the shell generated for the default Bakta container invocation without starting it. Read stdout. No inputs are required.",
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
                  "op": "eq",
                  "ref": {
                    "input": "compile"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
      "id": "#genome-annotation",
      "class": "CommandLineTool",
      "label": "Annotate a bacterial genome assembly",
      "doc": "Use a nucleotide FASTA of an existing bacterial isolate assembly, for example a public teaching strain of Bacillus subtilis. The input is assembled sequence rather than raw reads. An installed, readable Bakta schema 6 database with its required dependencies is a prerequisite. The package does not bundle it. Choose a prepared database visible in the job backend. The release's missing-database error was exercised. Positive annotation files below are documented from the release. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The image also ships a reduced upstream schema 6 database for offline packaging checks only. Use a complete production database for actual records.",
      "baseCommand": [
        "taf-bakta",
        "bakta"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the native option list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the built-in bakta help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print bakta 1.12.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "genome",
          "label": "Genome assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the existing assembled nucleotide sequences from FASTA, including supported compressed FASTA.\nValue: One readable FASTA file at a staged, backend-visible path.\nIf omitted: A data run needs the positional file. Help and version can be queried separately.\nConditions: Place it after named switches. Reference cwltool sets the command's HOME to its job output directory. The tagged launcher's default mounts therefore miss the separate staged inputs. For Podman, put the original files/directories, their symlink targets and CWL staging under a private absolute directory, e.g. /data/bakta-inputs. Create its stage subdirectory first. Set TAFFISH_CONTAINER_BACKEND=podman and TAFFISH_PODMAN_RUN_ARGS to -v /data/bakta-inputs:/data/bakta-inputs:ro, substituting your actual path. Pass --preserve-environment once for each of those two variables to cwltool. Use --tmpdir-prefix /data/bakta-inputs/stage/t and a separate writable --tmp-outdir-prefix. The backend must see both the staged path and its resolved source at the same absolute locations.\nExample: teaching-assembly.fna."
        },
        {
          "id": "output",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination for the named results and log.\nValue: A writable directory path. A fresh single-component relative name also works with the declared CWL collection patterns.\nIf omitted: Bakta uses the absolute current working directory and accepts that existing path.\nConditions: An existing destination supplied as a relative path, including '.', normally requires --force. The check compares the path before resolving it. A new directory is created, including parents.\nExample: Use tables for a fresh directory below the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stem used for named results.\nValue: A simple filename component, for example panel.\nIf omitted: The input basename with only its last extension removed is used. An empty prefix also selects that default.\nConditions: Choose a distinct visible prefix for each run. The program joins the prefix to the output path. Avoid path separators, hidden names and collisions when using the indicated CWL outputs.\nExample: Use panel to get filenames beginning with panel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix",
            "short": "-p"
          }
        },
        {
          "id": "force",
          "label": "Reuse an existing output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow reuse of an existing writable output directory.\nValue: A switch.\nIf omitted: A new directory works. An explicit existing path other than the absolute current directory triggers an error.\nConditions: Matching filenames can be overwritten. Files from prior runs can remain. Use this only for an intentionally reusable directory.\nExample: Enable --force only for a prepared scratch output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "verbose",
          "label": "Print task settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Print additional runtime and path information.\nValue: A switch.\nIf omitted: The regular progress display is used.\nConditions: Read stdout for task settings and consult the native log for diagnostics.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "debug",
          "label": "Keep temporary data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable verbose debug reporting and preserve the task's temporary directory.\nValue: A switch.\nIf omitted: Native cleanup removes its task-specific temporary directory.\nConditions: Use an isolated writable location and read the reported temporary path.\nExample: Enable --debug for one disposable job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "tmp_dir",
          "label": "Existing writable temporary parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--tmp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create this run's temporary directory under a chosen parent.\nValue: A path to an existing directory writable inside the execution backend. Raw paths are not staged by CWL.\nIf omitted: Bakta chooses the platform temporary location.\nConditions: The parent must exist in the actual backend and accept creation of a new directory.\nExample: Use /tmp in a Linux backend.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tmp-dir"
          }
        },
        {
          "id": "db",
          "label": "Prepared schema 6 database",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the directory containing a complete compatible Bakta database.\nValue: An existing Directory resource. Choose the extracted database root, not its archive or a parent containing multiple releases.\nIf omitted: Bakta consults BAKTA_DB and then the database directory associated with its installed package. Set an explicit directory when that environment is unavailable.\nConditions: The underlying backend must be able to read it. A CWL runner may stage a Directory, which can be large. The bundled testdata/db-light directory is an incomplete smoke fixture. Select your prepared production database for an analysis.\nExample: Choose the already prepared db-light directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--db",
            "short": "-d"
          }
        },
        {
          "id": "threads",
          "label": "Number of worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the requested CPU concurrency.\nValue: An integer from zero through the CPUs available to this process.\nIf omitted: Zero is the native default and requests the available CPUs.\nConditions: A negative value or a request above the detected allocation fails.\nExample: Use 1 for a one-CPU job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "minimum",
          "label": "Minimum sequence length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--min-contig-length"
          },
          "doc": "Purpose: Filter short input records before annotation.\nValue: A positive number of nucleotide bases.\nIf omitted: The normal minimum is 1 base. Compliant mode sets a minimum of 200.\nConditions: Zero and negative values are rejected. Set it for the lengths present in the input.\nExample: Use 200 for a 200-base minimum.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-contig-length",
            "short": "-m"
          }
        },
        {
          "id": "skip_plot",
          "label": "Skip circular figures",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--skip-plot"
          },
          "doc": "Purpose: Omit the usual PNG/SVG drawing step.\nValue: A switch.\nIf omitted: An ordinary complete run draws figures. Native meta mode also skips drawing.\nConditions: Leave this off when expecting a circular figure.\nExample: Enable --skip-plot for tables and sequence files only.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-plot"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "label": "Collected annotation files",
          "doc": "For prefix panel, expect panel.json (reusable genome report), panel.tsv, panel.inference.tsv, panel.gff3, panel.gbff, panel.embl, panel.fna, panel.ffn, panel.faa, panel.txt and panel.log. The hypothetical-protein pair depends on the CDS step; PNG and SVG depend on plotting. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.gff3",
              "*/*.gff3",
              "*.gbff",
              "*/*.gbff",
              "*.embl",
              "*/*.embl",
              "*.fna",
              "*/*.fna",
              "*.ffn",
              "*/*.ffn",
              "*.faa",
              "*/*.faa",
              "*.txt",
              "*/*.txt",
              "*.json",
              "*/*.json",
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Options available from the native help outside this form: --genus, --species, --strain, --plasmid, --complete, --prodigal-tf, --translation-table, --gram, --locus, --locus-tag, --locus-tag-increment, --keep-contig-headers, --compliant, --replicons/-r, --regions, --proteins, --hmms, --meta, --partial, --skip-trna, --skip-tmrna, --skip-rrna, --skip-ncrna, --skip-ncrna-region, --skip-crispr, --skip-cds, --skip-pseudo, --skip-sorf, --skip-gap, --skip-ori, --skip-filter."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
                "input": "genome"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "db"
              },
              {
                "input": "threads"
              },
              {
                "input": "minimum"
              },
              {
                "input": "skip_plot"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-nonnegative",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Threads must be zero or positive for a data run.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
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
                      "input": "version"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "positive-minimum",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "minimum"
              },
              "value": 1
            },
            "doc": "The normal minimum length must be at least one.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "minimum"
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
                      "input": "version"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the native option list",
            "doc": "Show the built-in bakta help. Read stdout. No database or input file is necessary.",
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
                "doc": "Show the built-in bakta help. Read stdout. No database or input file is necessary.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta 1.12.1. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta 1.12.1. Read stdout without supplying a database or input.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "annotate",
            "label": "Annotate with a prepared local database",
            "doc": "Choose an existing assembly FASTA and the extracted schema 6 database. The plain launcher syntax starts with the explicit command bakta. The minimal job uses the current working directory and the input stem. For prefix panel, expect panel.json (reusable genome report), panel.tsv, panel.inference.tsv, panel.gff3, panel.gbff, panel.embl, panel.fna, panel.ffn, panel.faa, panel.txt and panel.log. The hypothetical-protein pair depends on the CDS step; PNG and SVG depend on plotting.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "db"
              },
              {
                "input": "threads"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "minimum"
              },
              {
                "input": "skip_plot"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an existing assembly FASTA and the extracted schema 6 database. The plain launcher syntax starts with the explicit command bakta. The minimal job uses the current working directory and the input stem. For prefix panel, expect panel.json (reusable genome report), panel.tsv, panel.inference.tsv, panel.gff3, panel.gbff, panel.embl, panel.fna, panel.ffn, panel.faa, panel.txt and panel.log. The hypothetical-protein pair depends on the CDS step; PNG and SVG depend on plotting.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "teaching-assembly.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  }
                ]
              },
              {
                "key": "named-run",
                "doc": "Choose a new results directory, a visible prefix and one CPU; read the files beginning with panel.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "teaching-assembly.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "panel"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 200
                  },
                  {
                    "ref": {
                      "input": "skip_plot"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "reuse-scratch",
                "doc": "In an intentionally reusable, writable review-scratch directory, use a fresh prefix audit and request verbose path reporting. Matching files may be overwritten and unrelated old files can remain. Check this run's log and resulting files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "teaching-assembly.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "review-scratch"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "audit"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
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
                "key": "retain-temporary",
                "doc": "For troubleshooting one disposable job, select the existing writable /tmp parent and keep the task's temporary subdirectory. Read its path on stdout. Retrieve the named final files from the usual output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "teaching-assembly.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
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
                      "input": "tmp_dir"
                    },
                    "value": "/tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genome"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotation_files"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "annotation_files",
            "label": "Named annotation files",
            "doc": "For prefix panel, expect panel.json (reusable genome report), panel.tsv, panel.inference.tsv, panel.gff3, panel.gbff, panel.embl, panel.fna, panel.ffn, panel.faa, panel.txt and panel.log. The hypothetical-protein pair depends on the CDS step; PNG and SVG depend on plotting. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "genome"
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
      "id": "#protein-annotation",
      "class": "CommandLineTool",
      "label": "Annotate protein FASTA records",
      "doc": "Use existing protein FASTA records, for example ordinary housekeeping proteins from an educational collection. Output is a protein annotation table and associated files. An installed, readable Bakta schema 6 database with its required dependencies is a prerequisite. The package does not bundle it. Choose a prepared database visible in the job backend. The release's missing-database error was exercised. Positive annotation files below are documented from the release. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The image also ships a reduced upstream schema 6 database for offline packaging checks only. Use a complete production database for actual records. For the hypothetical-protein table, check each row's width and consult the corresponding protein JSON feature for missing values.",
      "baseCommand": [
        "taf-bakta",
        "bakta_proteins"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the native option list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the built-in bakta_proteins help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print bakta_proteins 1.12.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        },
        {
          "id": "proteins",
          "label": "Protein FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the existing amino-acid records from FASTA, including supported compressed FASTA.\nValue: One readable FASTA file at a staged, backend-visible path.\nIf omitted: A data run needs the positional file. Help and version can be queried separately.\nConditions: Place it after named switches. Reference cwltool sets the command's HOME to its job output directory. The tagged launcher's default mounts therefore miss the separate staged inputs. For Podman, put the original files/directories, their symlink targets and CWL staging under a private absolute directory, e.g. /data/bakta-inputs. Create its stage subdirectory first. Set TAFFISH_CONTAINER_BACKEND=podman and TAFFISH_PODMAN_RUN_ARGS to -v /data/bakta-inputs:/data/bakta-inputs:ro, substituting your actual path. Pass --preserve-environment once for each of those two variables to cwltool. Use --tmpdir-prefix /data/bakta-inputs/stage/t and a separate writable --tmp-outdir-prefix. The backend must see both the staged path and its resolved source at the same absolute locations.\nExample: educational-proteins.faa."
        },
        {
          "id": "output",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination for the named results and log.\nValue: A writable directory path. A fresh single-component relative name also works with the declared CWL collection patterns.\nIf omitted: Bakta uses the absolute current working directory and accepts that existing path.\nConditions: An existing destination supplied as a relative path, including '.', normally requires --force. The check compares the path before resolving it. A new directory is created, including parents.\nExample: Use tables for a fresh directory below the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stem used for named results.\nValue: A simple filename component, for example panel.\nIf omitted: The input basename with only its last extension removed is used. An empty prefix also selects that default.\nConditions: Choose a distinct visible prefix for each run. The program joins the prefix to the output path. Avoid path separators, hidden names and collisions when using the indicated CWL outputs.\nExample: Use panel to get filenames beginning with panel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix",
            "short": "-p"
          }
        },
        {
          "id": "force",
          "label": "Reuse an existing output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow reuse of an existing writable output directory.\nValue: A switch.\nIf omitted: A new directory works. An explicit existing path other than the absolute current directory triggers an error.\nConditions: Matching filenames can be overwritten. Files from prior runs can remain. Use this only for an intentionally reusable directory.\nExample: Enable --force only for a prepared scratch output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "verbose",
          "label": "Print task settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Print additional runtime and path information.\nValue: A switch.\nIf omitted: The regular progress display is used.\nConditions: Read stdout for task settings and consult the native log for diagnostics.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "debug",
          "label": "Keep temporary data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable verbose debug reporting and preserve the task's temporary directory.\nValue: A switch.\nIf omitted: Native cleanup removes its task-specific temporary directory.\nConditions: Use an isolated writable location and read the reported temporary path.\nExample: Enable --debug for one disposable job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "tmp_dir",
          "label": "Existing writable temporary parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--tmp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create this run's temporary directory under a chosen parent.\nValue: A path to an existing directory writable inside the execution backend. Raw paths are not staged by CWL.\nIf omitted: Bakta chooses the platform temporary location.\nConditions: The parent must exist in the actual backend and accept creation of a new directory.\nExample: Use /tmp in a Linux backend.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tmp-dir"
          }
        },
        {
          "id": "db",
          "label": "Prepared schema 6 database",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the directory containing a complete compatible Bakta database.\nValue: An existing Directory resource. Choose the extracted database root, not its archive or a parent containing multiple releases.\nIf omitted: Bakta consults BAKTA_DB and then the database directory associated with its installed package. Set an explicit directory when that environment is unavailable.\nConditions: The underlying backend must be able to read it. A CWL runner may stage a Directory, which can be large. The bundled testdata/db-light directory is an incomplete smoke fixture. Select your prepared production database for an analysis.\nExample: Choose the already prepared db-light directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--db",
            "short": "-d"
          }
        },
        {
          "id": "threads",
          "label": "Number of worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the requested CPU concurrency.\nValue: An integer from zero through the CPUs available to this process.\nIf omitted: Zero is the native default and requests the available CPUs.\nConditions: A negative value or a request above the detected allocation fails.\nExample: Use 1 for a one-CPU job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "label": "Collected annotation files",
          "doc": "For a prefix panel, look for panel.tsv, panel.inference.tsv, panel.hypotheticals.tsv, panel.faa, panel.json and panel.log. Protein JSON has a features collection and cannot feed the genome re-export or plot forms. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The ordinary protein TSV's COG column puts sorted COG identifiers first, followed by sorted category labels. The hypothetical TSV can have fewer fields than its header. With nonzero archived mass and pI, the released writer emitted just ID, length and mass under a five-column header. Check the data row width before reading pI or Pfam. For the same record ID consult the protein output prefix.json, features[].seq_stats.isoelectric_point and features[].db_xrefs when present. Read features[].seq_stats.molecular_weight in daltons; the TSV mass uses kDa.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.json",
              "*/*.json",
              "*.faa",
              "*/*.faa",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Options available from the native help outside this form: --proteins, --hmms."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
                "input": "proteins"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "db"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-nonnegative",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Threads must be zero or positive for a data run.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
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
                      "input": "version"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the native option list",
            "doc": "Show the built-in bakta_proteins help. Read stdout. No database or input file is necessary.",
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
                "doc": "Show the built-in bakta_proteins help. Read stdout. No database or input file is necessary.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_proteins 1.12.1. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_proteins 1.12.1. Read stdout without supplying a database or input.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "annotate",
            "label": "Annotate with a prepared local database",
            "doc": "Choose an existing protein FASTA collection and the extracted schema 6 database. The plain launcher syntax starts with the explicit command bakta_proteins. The minimal job uses the current working directory and the input stem. For a prefix panel, look for panel.tsv, panel.inference.tsv, panel.hypotheticals.tsv, panel.faa, panel.json and panel.log. Protein JSON has a features collection and cannot feed the genome re-export or plot forms.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "proteins"
              },
              {
                "input": "db"
              },
              {
                "input": "threads"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              }
            ],
            "common": [
              {
                "input": "proteins"
              },
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an existing protein FASTA collection and the extracted schema 6 database. The plain launcher syntax starts with the explicit command bakta_proteins. The minimal job uses the current working directory and the input stem. For a prefix panel, look for panel.tsv, panel.inference.tsv, panel.hypotheticals.tsv, panel.faa, panel.json and panel.log. Protein JSON has a features collection and cannot feed the genome re-export or plot forms.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "educational-proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  }
                ]
              },
              {
                "key": "named-run",
                "doc": "Choose a new results directory, a visible prefix and one CPU; read the files beginning with panel.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "educational-proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "results"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "panel"
                  }
                ]
              },
              {
                "key": "reuse-scratch",
                "doc": "In an intentionally reusable, writable review-scratch directory, use a fresh prefix audit and request verbose path reporting. Matching files may be overwritten and unrelated old files can remain. Check this run's log and resulting files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "educational-proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "review-scratch"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "audit"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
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
                "key": "retain-temporary",
                "doc": "For troubleshooting one disposable job, select the existing writable /tmp parent and keep the task's temporary subdirectory. Read its path on stdout. Retrieve the named final files from the usual output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "educational-proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "db-light"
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
                      "input": "tmp_dir"
                    },
                    "value": "/tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotation_files"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "annotation_files",
            "label": "Named annotation files",
            "doc": "For a prefix panel, look for panel.tsv, panel.inference.tsv, panel.hypotheticals.tsv, panel.faa, panel.json and panel.log. Protein JSON has a features collection and cannot feed the genome re-export or plot forms. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The ordinary protein TSV's COG column puts sorted COG identifiers first, followed by sorted category labels. The hypothetical TSV can have fewer fields than its header. With nonzero archived mass and pI, the released writer emitted just ID, length and mass under a five-column header. Check the data row width before reading pI or Pfam. For the same record ID consult the protein output prefix.json, features[].seq_stats.isoelectric_point and features[].db_xrefs when present. Read features[].seq_stats.molecular_weight in daltons; the TSV mass uses kDa.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "proteins"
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
      "id": "#reexport",
      "class": "CommandLineTool",
      "label": "Re-export a saved genome report",
      "doc": "Regenerate tables, exchange files and figures from the same report. This command does not create a replacement genome JSON. Use a pre-existing Bakta genome result JSON, optionally compressed. Choose a report with at least one sequence, its bases and record metadata, a features array (which can be empty), the genome object, run timestamps and version/database metadata. The JSON from bakta_proteins has a different layout. A FASTA file or arbitrary JSON cannot stand in for this saved report. Re-export also needs the stats object to finish the TXT summary. A missing field can leave apparently complete exchange files, figures and a partial TXT before a nonzero exit. Verify the exit status and the summary contents. No production database is required for this operation. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
      "baseCommand": [
        "taf-bakta",
        "bakta_io"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the native option list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the built-in bakta_io help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print bakta_io 1.12.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        },
        {
          "id": "archive",
          "label": "Existing Bakta genome JSON",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a pre-existing Bakta genome result JSON, optionally compressed. Choose a report with at least one sequence, its bases and record metadata, a features array (which can be empty), the genome object, run timestamps and version/database metadata. The JSON from bakta_proteins has a different layout. A FASTA file or arbitrary JSON cannot stand in for this saved report. Re-export also needs the stats object to finish the TXT summary. A missing field can leave apparently complete exchange files, figures and a partial TXT before a nonzero exit. Verify the exit status and the summary contents.\nValue: One readable saved genome annotation JSON file at a staged, backend-visible path.\nIf omitted: A data run needs the positional file. Help and version can be queried separately.\nConditions: Place it after named switches. Reference cwltool sets the command's HOME to its job output directory. The tagged launcher's default mounts therefore miss the separate staged inputs. For Podman, put the original files/directories, their symlink targets and CWL staging under a private absolute directory, e.g. /data/bakta-inputs. Create its stage subdirectory first. Set TAFFISH_CONTAINER_BACKEND=podman and TAFFISH_PODMAN_RUN_ARGS to -v /data/bakta-inputs:/data/bakta-inputs:ro, substituting your actual path. Pass --preserve-environment once for each of those two variables to cwltool. Use --tmpdir-prefix /data/bakta-inputs/stage/t and a separate writable --tmp-outdir-prefix. The backend must see both the staged path and its resolved source at the same absolute locations.\nExample: curated.result.json."
        },
        {
          "id": "output",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination for the named results and log.\nValue: A writable directory path. A fresh single-component relative name also works with the declared CWL collection patterns.\nIf omitted: Bakta uses the absolute current working directory and accepts that existing path.\nConditions: An existing destination supplied as a relative path, including '.', normally requires --force. The check compares the path before resolving it. A new directory is created, including parents.\nExample: Use tables for a fresh directory below the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stem used for named results.\nValue: A simple filename component, for example panel.\nIf omitted: The input basename with only its last extension removed is used. An empty prefix also selects that default.\nConditions: Choose a distinct visible prefix for each run. The program joins the prefix to the output path. Avoid path separators, hidden names and collisions when using the indicated CWL outputs.\nExample: Use panel to get filenames beginning with panel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix",
            "short": "-p"
          }
        },
        {
          "id": "force",
          "label": "Reuse an existing output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow reuse of an existing writable output directory.\nValue: A switch.\nIf omitted: A new directory works. An explicit existing path other than the absolute current directory triggers an error.\nConditions: Matching filenames can be overwritten. Files from prior runs can remain. Use this only for an intentionally reusable directory.\nExample: Enable --force only for a prepared scratch output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "verbose",
          "label": "Print task settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Print additional runtime and path information.\nValue: A switch.\nIf omitted: The regular progress display is used.\nConditions: Read stdout for task settings and consult the native log for diagnostics.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "debug",
          "label": "Keep temporary data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable verbose debug reporting and preserve the task's temporary directory.\nValue: A switch.\nIf omitted: Native cleanup removes its task-specific temporary directory.\nConditions: Use an isolated writable location and read the reported temporary path.\nExample: Enable --debug for one disposable job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "tmp_dir",
          "label": "Existing writable temporary parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--tmp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create this run's temporary directory under a chosen parent.\nValue: A path to an existing directory writable inside the execution backend. Raw paths are not staged by CWL.\nIf omitted: Bakta chooses the platform temporary location.\nConditions: The parent must exist in the actual backend and accept creation of a new directory.\nExample: Use /tmp in a Linux backend.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tmp-dir"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "exchange_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected exchange files",
          "doc": "Look for prefix.tsv, .inference.tsv, .hypotheticals.tsv, .gff3, .gbff, .embl, .fna, .ffn, .faa, .hypotheticals.faa, .txt and .reconstruction.log. Inspect the TXT summary and IDs in the FNA/GFF3/GenBank/EMBL outputs. With no annotated features, valid FAA and FFN files may have zero bytes. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
          "outputBinding": {
            "glob": [
              "*.gff3",
              "*/*.gff3",
              "*.gbff",
              "*/*.gbff",
              "*.embl",
              "*/*.embl",
              "*.fna",
              "*/*.fna",
              "*.ffn",
              "*/*.ffn",
              "*.faa",
              "*/*.faa",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.log",
              "*/*.log"
            ]
          }
        },
        {
          "id": "figures",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected figures",
          "doc": "Look for prefix.png and prefix.svg in the same destination as the tables. Both were drawn even with no annotated features in the two-panel archive. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg"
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
                "input": "archive"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the native option list",
            "doc": "Show the built-in bakta_io help. Read stdout. No database or input file is necessary.",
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
                "doc": "Show the built-in bakta_io help. Read stdout. No database or input file is necessary.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_io 1.12.1. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_io 1.12.1. Read stdout without supplying a database or input.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "rebuild",
            "label": "Reconstruct the saved genome files",
            "doc": "Supply an existing complete genome JSON. With curated.result.json and the output setting omitted, open curated.result.txt for the summary and curated.result.gff3 for sequence coordinates in the working directory. This reconstructs the saved records and does not rerun annotation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "archive"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              }
            ],
            "common": [
              {
                "input": "archive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an existing complete genome JSON. With curated.result.json and the output setting omitted, open curated.result.txt for the summary and curated.result.gff3 for sequence coordinates in the working directory. This reconstructs the saved records and does not rerun annotation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "For a new tables directory and prefix panel, read tables/panel.txt, tables/panel.gff3 and tables/panel.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "tables"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "panel"
                  }
                ]
              },
              {
                "key": "reuse-scratch",
                "doc": "In an intentionally reusable, writable review-scratch directory, use a fresh prefix audit and request verbose path reporting. Matching files may be overwritten and unrelated old files can remain. Check this run's log and resulting files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "review-scratch"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "audit"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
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
                "key": "retain-temporary",
                "doc": "For troubleshooting one disposable job, select the existing writable /tmp parent and keep the task's temporary subdirectory. Read its path on stdout. Retrieve the named final files from the usual output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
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
                      "input": "tmp_dir"
                    },
                    "value": "/tmp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rebuild",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "archive"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "exchange_files",
              "figures"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "compressed",
            "label": "Read an existing compressed report",
            "doc": "Use the gzipped archive curated.result.json.gz as one File. Its native default prefix is curated.result.json, giving curated.result.json.txt, curated.result.json.gff3 and curated.result.json.png.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "archive"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              }
            ],
            "common": [
              {
                "input": "archive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the gzipped archive curated.result.json.gz as one File. Its native default prefix is curated.result.json, giving curated.result.json.txt, curated.result.json.gff3 and curated.result.json.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json.gz"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compressed",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "archive"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "exchange_files",
              "figures"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "exchange_files",
            "label": "Named exchange files",
            "doc": "Look for prefix.tsv, .inference.tsv, .hypotheticals.tsv, .gff3, .gbff, .embl, .fna, .ffn, .faa, .hypotheticals.faa, .txt and .reconstruction.log. Inspect the TXT summary and IDs in the FNA/GFF3/GenBank/EMBL outputs. With no annotated features, valid FAA and FFN files may have zero bytes. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "archive"
              }
            }
          },
          {
            "key": "figures",
            "label": "Named figures",
            "doc": "Look for prefix.png and prefix.svg in the same destination as the tables. Both were drawn even with no annotated features in the two-panel archive. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "archive"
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
      "id": "#plot",
      "class": "CommandLineTool",
      "label": "Draw figures from a saved genome report",
      "doc": "Draw PNG and SVG for all or selected sequences. Use a pre-existing Bakta genome result JSON, optionally compressed. Choose a report with at least one sequence, its bases and record metadata, a features array (which can be empty), the genome object, run timestamps and version/database metadata. The JSON from bakta_proteins has a different layout. A FASTA file or arbitrary JSON cannot stand in for this saved report. This plotting program does not read the summary stats object. No production database is required for this operation. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. In 1.12.1 both short-sequence GC track functions handle a one-base record. The release drew PNG and SVG for the saved one-base example.",
      "baseCommand": [
        "taf-bakta",
        "bakta_plot"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the native option list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the built-in bakta_plot help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print bakta_plot 1.12.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "archive",
          "label": "Existing Bakta genome JSON",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a pre-existing Bakta genome result JSON, optionally compressed. Choose a report with at least one sequence, its bases and record metadata, a features array (which can be empty), the genome object, run timestamps and version/database metadata. The JSON from bakta_proteins has a different layout. A FASTA file or arbitrary JSON cannot stand in for this saved report. This plotting program does not read the summary stats object.\nValue: One readable saved genome annotation JSON file at a staged, backend-visible path.\nIf omitted: A data run needs the positional file. Help and version can be queried separately.\nConditions: Place it after named switches. Reference cwltool sets the command's HOME to its job output directory. The tagged launcher's default mounts therefore miss the separate staged inputs. For Podman, put the original files/directories, their symlink targets and CWL staging under a private absolute directory, e.g. /data/bakta-inputs. Create its stage subdirectory first. Set TAFFISH_CONTAINER_BACKEND=podman and TAFFISH_PODMAN_RUN_ARGS to -v /data/bakta-inputs:/data/bakta-inputs:ro, substituting your actual path. Pass --preserve-environment once for each of those two variables to cwltool. Use --tmpdir-prefix /data/bakta-inputs/stage/t and a separate writable --tmp-outdir-prefix. The backend must see both the staged path and its resolved source at the same absolute locations.\nExample: curated.result.json."
        },
        {
          "id": "output",
          "label": "Output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination for the named results and log.\nValue: A writable directory path. A fresh single-component relative name also works with the declared CWL collection patterns.\nIf omitted: Bakta uses the absolute current working directory and accepts that existing path.\nConditions: An existing destination supplied as a relative path, including '.', normally requires --force. The check compares the path before resolving it. A new directory is created, including parents.\nExample: Use tables for a fresh directory below the working directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "prefix",
          "label": "Result filename prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--prefix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the stem used for named results.\nValue: A simple filename component, for example panel.\nIf omitted: The input basename with only its last extension removed is used. An empty prefix also selects that default.\nConditions: Choose a distinct visible prefix for each run. The program joins the prefix to the output path. Avoid path separators, hidden names and collisions when using the indicated CWL outputs.\nExample: Use panel to get filenames beginning with panel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prefix",
            "short": "-p"
          }
        },
        {
          "id": "force",
          "label": "Reuse an existing output directory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow reuse of an existing writable output directory.\nValue: A switch.\nIf omitted: A new directory works. An explicit existing path other than the absolute current directory triggers an error.\nConditions: Matching filenames can be overwritten. Files from prior runs can remain. Use this only for an intentionally reusable directory.\nExample: Enable --force only for a prepared scratch output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "verbose",
          "label": "Print task settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Print additional runtime and path information.\nValue: A switch.\nIf omitted: The regular progress display is used.\nConditions: Read stdout for task settings and consult the native log for diagnostics.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "debug",
          "label": "Keep temporary data",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable verbose debug reporting and preserve the task's temporary directory.\nValue: A switch.\nIf omitted: Native cleanup removes its task-specific temporary directory.\nConditions: Use an isolated writable location and read the reported temporary path.\nExample: Enable --debug for one disposable job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "tmp_dir",
          "label": "Existing writable temporary parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--tmp-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create this run's temporary directory under a chosen parent.\nValue: A path to an existing directory writable inside the execution backend. Raw paths are not staged by CWL.\nIf omitted: Bakta chooses the platform temporary location.\nConditions: The parent must exist in the actual backend and accept creation of a new directory.\nExample: Use /tmp in a Linux backend.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tmp-dir"
          }
        },
        {
          "id": "config",
          "label": "Optional plot colors YAML",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Override named colors in the native plot configuration.\nValue: One readable YAML mapping, for example a colors mapping with a backbone color.\nIf omitted: The packaged color palette is used.\nConditions: Use the color keys supported by this release. An unreadable or malformed file prevents drawing.\nExample: Choose colors.yaml containing a colors mapping with backbone set to '#333333'.",
          "taffish:cli": {
            "origin": "local",
            "long": "--config",
            "short": "-c"
          }
        },
        {
          "id": "sequences",
          "label": "Sequences to draw",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--sequences",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Draw just the named records from the saved report.\nValue: Use all for the whole report, or one comma-separated argument containing one-based record positions or sequence IDs. IDs match case-insensitively; avoid spaces after commas.\nIf omitted: The native default is the lowercase literal all.\nConditions: Unmatched tokens are skipped. With no matches the released command exits 0 and can write only the log. Inspect PNG/SVG existence. The filename suffix preserves matching selector order and repetitions, using each number or the original spelling of the matched ID. The figure contains each selected record once, in archive order before any clipping to the longest 20.\nExample: With PanelA then PanelB, use 2,panela to produce suffix _2_PanelA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sequences"
          }
        },
        {
          "id": "style",
          "label": "Plot tracks",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "features",
                "cog"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--type"
          },
          "doc": "Purpose: Choose how to display saved features.\nValue: features groups tracks by feature class; cog groups them by the stored COG categories.\nIf omitted: The features view is selected.\nConditions: Choose a mode suitable for the existing records. A report without feature assignments still has sequence tracks.\nExample: Choose cog for COG-colored tracks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--type"
          }
        },
        {
          "id": "label",
          "label": "Plot centre label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--label",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace the generated centre label.\nValue: One line of text. Spaces are allowed.\nIf omitted: Bakta derives the label from the genome metadata and sequence length.\nConditions: Native Bakta can insert line breaks at a vertical bar. The released Core word encoder rejects that character before this CWL job launches. Use a single-line label in this form.\nExample: Use Archive Panels for a one-line label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label"
          }
        },
        {
          "id": "size",
          "label": "Figure size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--size"
          },
          "doc": "Purpose: Set figure size for the rendered figure.\nValue: Choose one of 4, 8, 16 inches.\nIf omitted: Bakta uses 8 inches.\nConditions: The parser rejects values outside the listed choices. Saved PNG dimensions may reflect the legend and bounding box.\nExample: Use 4 inches.",
          "taffish:cli": {
            "origin": "local",
            "long": "--size"
          }
        },
        {
          "id": "dpi",
          "label": "Raster resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set raster resolution for the rendered figure.\nValue: Choose one of 150, 300, 600 dots per inch.\nIf omitted: Bakta uses 300 dots per inch.\nConditions: The parser rejects values outside the listed choices. Saved PNG dimensions may reflect the legend and bounding box.\nExample: Use 150 dots per inch.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "figures",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected figures",
          "doc": "Whole-report plots use prefix.png and prefix.svg. Selected reports append a suffix of matched selectors before .png/.svg. When a selection matches nothing, the figure array may be empty despite exit 0. More than 20 sequences in a plot are clipped to the 20 longest. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg"
            ]
          }
        },
        {
          "id": "plot_log",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Collected plot log",
          "doc": "The native log uses prefix.log, including when no sequence selector matches. A log alone does not show that figures were written. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
                "input": "archive"
              },
              {
                "input": "output"
              },
              {
                "input": "prefix"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "config"
              },
              {
                "input": "sequences"
              },
              {
                "input": "style"
              },
              {
                "input": "label"
              },
              {
                "input": "size"
              },
              {
                "input": "dpi"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "allowed-size",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "size"
                  },
                  "value": 4
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "size"
                  },
                  "value": 8
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "size"
                  },
                  "value": 16
                }
              ]
            },
            "doc": "Choose a supported figure size.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "size"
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
                      "input": "version"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "allowed-dpi",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "dpi"
                  },
                  "value": 150
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "dpi"
                  },
                  "value": 300
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "dpi"
                  },
                  "value": 600
                }
              ]
            },
            "doc": "Choose a supported raster resolution.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dpi"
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
                      "input": "version"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read the native option list",
            "doc": "Show the built-in bakta_plot help. Read stdout. No database or input file is necessary.",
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
                "doc": "Show the built-in bakta_plot help. Read stdout. No database or input file is necessary.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_plot 1.12.1. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_plot 1.12.1. Read stdout without supplying a database or input.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "all",
            "label": "Plot all sequences in the archived report",
            "doc": "Supply curated.result.json. The minimal job produces curated.result.png, curated.result.svg and curated.result.log in the working directory. Open the PNG or scalable SVG. No genome FASTA or database path is needed.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "archive"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "style"
              },
              {
                "input": "config"
              },
              {
                "input": "size"
              },
              {
                "input": "dpi"
              },
              {
                "input": "label"
              }
            ],
            "common": [
              {
                "input": "archive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply curated.result.json. The minimal job produces curated.result.png, curated.result.svg and curated.result.log in the working directory. Open the PNG or scalable SVG. No genome FASTA or database path is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  }
                ]
              },
              {
                "key": "small",
                "doc": "Request the 4-inch, 150-DPI rendering. Inspect the actual saved PNG dimensions if they matter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 150
                  }
                ]
              },
              {
                "key": "reuse-scratch",
                "doc": "In an intentionally reusable, writable review-scratch directory, use a fresh prefix audit and request verbose path reporting. Matching files may be overwritten and unrelated old files can remain. Check this run's log and resulting files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "review-scratch"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "audit"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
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
                "key": "retain-temporary",
                "doc": "For troubleshooting one disposable job, select the existing writable /tmp parent and keep the task's temporary subdirectory. Read its path on stdout. Retrieve the named final files from the usual output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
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
                      "input": "tmp_dir"
                    },
                    "value": "/tmp"
                  }
                ]
              },
              {
                "key": "single-base",
                "doc": "Use a complete saved genome report single.json with one G base, one sequence and no features. Select 4 inches and 150 DPI. In this fixture the command wrote single.png (704 by 704 pixels), single.svg and single.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 150
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "archive"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "plot_log"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "subset",
            "label": "Plot selected records by number or ID",
            "doc": "In curated.result.json with PanelA then PanelB, select 2 to get curated.result_2.png and curated.result_2.svg in the working directory. Verify the selected record exists and check both result files.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "archive"
              },
              {
                "input": "sequences"
              },
              {
                "input": "prefix"
              },
              {
                "input": "output"
              },
              {
                "input": "force"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              },
              {
                "input": "tmp_dir"
              },
              {
                "input": "style"
              },
              {
                "input": "config"
              },
              {
                "input": "size"
              },
              {
                "input": "dpi"
              },
              {
                "input": "label"
              }
            ],
            "common": [
              {
                "input": "archive"
              },
              {
                "input": "sequences"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "In curated.result.json with PanelA then PanelB, select 2 to get curated.result_2.png and curated.result_2.svg in the working directory. Verify the selected record exists and check both result files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": "2"
                  }
                ]
              },
              {
                "key": "mixed-selectors",
                "doc": "With the two known IDs, a compressed archive, colors.yaml and these settings, read figures/panels_2_PanelA.png and .svg, plus figures/panels.log. Unmatched tokens are silently dropped.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "archive"
                    },
                    "value": {
                      "class": "File",
                      "location": "curated.result.json.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": "2,panela"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "figures"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "panels"
                  },
                  {
                    "ref": {
                      "input": "size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 150
                  },
                  {
                    "ref": {
                      "input": "config"
                    },
                    "value": {
                      "class": "File",
                      "location": "colors.yaml"
                    }
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "cog"
                  },
                  {
                    "ref": {
                      "input": "label"
                    },
                    "value": "Archive Panels"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-subset",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "archive"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sequences"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "sequences"
                      },
                      "value": ""
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "sequences"
                      },
                      "value": "all"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "figures",
              "plot_log"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "figures",
            "label": "Named figures",
            "doc": "Whole-report plots use prefix.png and prefix.svg. Selected reports append a suffix of matched selectors before .png/.svg. When a selection matches nothing, the figure array may be empty despite exit 0. More than 20 sequences in a plot are clipped to the 20 longest. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "archive"
              }
            }
          },
          {
            "key": "plot_log",
            "label": "Named plot log",
            "doc": "The native log uses prefix.log, including when no sequence selector matches. A log alone does not show that figures were written. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "archive"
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
      "id": "#database",
      "class": "CommandLineTool",
      "label": "Inspect the database manager",
      "doc": "Read the help for the database manager shipped with Bakta 1.12.1. This Bakta expects a schema 6 database. Choose a named subcommand help to inspect its inputs and side effects. An extracted, compatible database is needed by the two annotation commands. Stored genome JSON exchange and drawing work independently.",
      "baseCommand": [
        "taf-bakta",
        "bakta_db"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read the native option list",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Show the built-in bakta_db help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print bakta_db 1.12.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This form covers the manager's information queries. Administrative subcommands have their own parameter-help entries."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
            "label": "Read the native option list",
            "doc": "Show the built-in bakta_db help. Read stdout. No database or input file is necessary.",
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
                "doc": "Show the built-in bakta_db help. Read stdout. No database or input file is necessary.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_db 1.12.1. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_db 1.12.1. Read stdout without supplying a database or input.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
      "id": "#db-list",
      "class": "CommandLineTool",
      "label": "Read the database list help",
      "doc": "The operational command reads online database metadata and displays available versions. Use the help switch in this form to inspect the interface offline. No database is accessed by the help query.",
      "baseCommand": [
        "taf-bakta",
        "bakta_db",
        "list"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Inspect the list options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the built-in help for bakta_db list.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Operational arguments --all and the administrative action are outside this offline information form."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Inspect the list options",
            "doc": "Print the built-in help for bakta_db list. Read stdout. This query needs no network, archive or existing database.",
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
                "doc": "Print the built-in help for bakta_db list. Read stdout. This query needs no network, archive or existing database.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
      "id": "#db-download",
      "class": "CommandLineTool",
      "label": "Read the database download help",
      "doc": "The operational command obtains and writes a database. It needs network access and disk space. Use the help switch in this form to inspect the interface offline. No database is accessed by the help query.",
      "baseCommand": [
        "taf-bakta",
        "bakta_db",
        "download"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Inspect the download options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the built-in help for bakta_db download.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Operational arguments --output/-o, --minor/-n, --type and the administrative action are outside this offline information form."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Inspect the download options",
            "doc": "Print the built-in help for bakta_db download. Read stdout. This query needs no network, archive or existing database.",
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
                "doc": "Print the built-in help for bakta_db download. Read stdout. This query needs no network, archive or existing database.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
      "id": "#db-install",
      "class": "CommandLineTool",
      "label": "Read the database install help",
      "doc": "The operational command extracts a local database archive into a writable destination. Further dependency setup can require external services. Use the help switch in this form to inspect the interface offline. No database is accessed by the help query.",
      "baseCommand": [
        "taf-bakta",
        "bakta_db",
        "install"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Inspect the install options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the built-in help for bakta_db install.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Operational arguments --db-file/-i, --output/-o and the administrative action are outside this offline information form."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Inspect the install options",
            "doc": "Print the built-in help for bakta_db install. Read stdout. This query needs no network, archive or existing database.",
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
                "doc": "Print the built-in help for bakta_db install. Read stdout. This query needs no network, archive or existing database.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
      "id": "#db-update",
      "class": "CommandLineTool",
      "label": "Read the database update help",
      "doc": "The operational command checks remote metadata and can replace the contents of an existing database. Use the help switch in this form to inspect the interface offline. No database is accessed by the help query.",
      "baseCommand": [
        "taf-bakta",
        "bakta_db",
        "update"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Inspect the update options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the built-in help for bakta_db update.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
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
          "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Operational arguments --db/-d, --tmp-dir/-t and the administrative action are outside this offline information form."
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
          "date": "2026-11-20",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Inspect the update options",
            "doc": "Print the built-in help for bakta_db update. Read stdout. This query needs no network, archive or existing database.",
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
                "doc": "Print the built-in help for bakta_db update. Read stdout. This query needs no network, archive or existing database.",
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
                  "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress or the requested command report on stdout. CWL captures it in capture.stdout. Named data and figures have separate paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/7c2f200e9472208ef917e6eb66b7d1e92df2c21f/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:20a1fecd1d0e00cb3d66fa46e6dff5ac557d78c3339a920becaaf60b37e162b9"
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
    }
  ]
}
