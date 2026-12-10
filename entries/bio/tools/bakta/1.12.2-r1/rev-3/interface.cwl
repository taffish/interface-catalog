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
  "taffish:entryBasis": "The tagged bakta 1.12.2-r1 release supplies the launcher, the five Bakta programs, the four bakta_db subcommands and any Bakta-specific wrapper helpers shipped by this release. This descriptor contains 13 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bakta",
    "name": "bakta",
    "version": "1.12.2-r1",
    "command": "taf-bakta"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a packaged command or inspect TAFFISH",
      "doc": "Use bakta for a genome FASTA, bakta_proteins for protein FASTA records, bakta_io to regenerate exchange files from a stored genome JSON, or bakta_plot for figures from that JSON. Select bakta_db or a subcommand's help for database administration. First-token --help/--version refer to TAFFISH. A first bare filename is dispatched as an executable by command mode. Name bakta explicitly before a FASTA path. With option-leading native arguments the default upstream command is bakta. Use -- --help for upstream help. This release inspects TAFFISH_BAKTA_DB_AUTO_MOUNT (default 1; set 0 to disable) and TAFFISH_BAKTA_DB_PATH. An explicit DB_PATH must identify a prepared physical root with valid manifest.json, FILES and READY. Without DB_PATH it searches the personal .local/share/taffish/databases/bakta/6.0-amr2026-08-07.1 root, /usr/local/share/taffish/databases/bakta/6.0-amr2026-08-07.1, then /opt/taffish/databases/bakta/6.0-amr2026-08-07.1. The wrapper exposes a valid root read-only as /bakta-db. It does not add --db. Automatic mounting checks manifest stamps, paths and file sizes; use the fixed resource helper --verify for all file hashes. Paths with spaces or reserved bind characters need explicit backend binds with automatic mounting disabled. With cwltool, HOME is the job directory; preserve the intended DB_PATH and AUTO_MOUNT environment explicitly, or use the staged Directory inputs. The staged examples use their own prepared directory. An invalid automatic root can block any container command, including helper help. For the local viewer, fixed resource helper and packaged checks choose their named entries.",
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
          "doc": "Purpose: Print the launcher identity, release 1.12.2-r1, kind and repository.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the packaging version",
            "doc": "Print the launcher identity, release 1.12.2-r1, kind and repository. Read stdout. No inputs are required.",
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
                "doc": "Print the launcher identity, release 1.12.2-r1, kind and repository. Read stdout. No inputs are required.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "doc": "Use a nucleotide FASTA of an existing bacterial isolate assembly, for example a public teaching strain of Bacillus subtilis. The input is assembled sequence rather than raw reads. An installed, readable Bakta schema 6 database with its required dependencies is a prerequisite. The package does not bundle it. Choose a prepared database visible in the job backend. The release's missing-database error was exercised. Positive annotation files below are documented from the release. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The image also ships a reduced upstream schema 6 database for offline packaging checks only. Use a complete production database for actual records. This release inspects TAFFISH_BAKTA_DB_AUTO_MOUNT (default 1; set 0 to disable) and TAFFISH_BAKTA_DB_PATH. An explicit DB_PATH must identify a prepared physical root with valid manifest.json, FILES and READY. Without DB_PATH it searches the personal .local/share/taffish/databases/bakta/6.0-amr2026-08-07.1 root, /usr/local/share/taffish/databases/bakta/6.0-amr2026-08-07.1, then /opt/taffish/databases/bakta/6.0-amr2026-08-07.1. The wrapper exposes a valid root read-only as /bakta-db. It does not add --db. Automatic mounting checks manifest stamps, paths and file sizes; use the fixed resource helper --verify for all file hashes. Paths with spaces or reserved bind characters need explicit backend binds with automatic mounting disabled. With cwltool, HOME is the job directory; preserve the intended DB_PATH and AUTO_MOUNT environment explicitly, or use the staged Directory inputs. The staged examples use their own prepared directory. An invalid automatic root can block any container command, including helper help.",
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
          "doc": "Purpose: Print bakta 1.12.2.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "doc": "Purpose: Omit the usual PNG/SVG drawing step.\nValue: A switch.\nIf omitted: A complete run draws figures, including native meta mode in 1.12.2.\nConditions: Leave this off when expecting a circular figure.\nExample: Enable --skip-plot for tables and sequence files only.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta 1.12.2. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta 1.12.2. Read stdout without supplying a database or input.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotation_files"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "annotation_files",
            "label": "Named annotation files",
            "doc": "For prefix panel, expect panel.json (reusable genome report), panel.tsv, panel.inference.tsv, panel.gff3, panel.gbff, panel.embl, panel.fna, panel.ffn, panel.faa, panel.txt and panel.log. The hypothetical-protein pair depends on the CDS step; PNG and SVG depend on plotting. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. Native meta mode now reaches the drawing step unless --skip-plot is enabled.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "doc": "Use existing protein FASTA records, for example ordinary housekeeping proteins from an educational collection. Output is a protein annotation table and associated files. An installed, readable Bakta schema 6 database with its required dependencies is a prerequisite. The package does not bundle it. Choose a prepared database visible in the job backend. The release's missing-database error was exercised. Positive annotation files below are documented from the release. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The image also ships a reduced upstream schema 6 database for offline packaging checks only. Use a complete production database for actual records. For the hypothetical-protein table, check each row's width and consult the corresponding protein JSON feature for missing values. This release inspects TAFFISH_BAKTA_DB_AUTO_MOUNT (default 1; set 0 to disable) and TAFFISH_BAKTA_DB_PATH. An explicit DB_PATH must identify a prepared physical root with valid manifest.json, FILES and READY. Without DB_PATH it searches the personal .local/share/taffish/databases/bakta/6.0-amr2026-08-07.1 root, /usr/local/share/taffish/databases/bakta/6.0-amr2026-08-07.1, then /opt/taffish/databases/bakta/6.0-amr2026-08-07.1. The wrapper exposes a valid root read-only as /bakta-db. It does not add --db. Automatic mounting checks manifest stamps, paths and file sizes; use the fixed resource helper --verify for all file hashes. Paths with spaces or reserved bind characters need explicit backend binds with automatic mounting disabled. With cwltool, HOME is the job directory; preserve the intended DB_PATH and AUTO_MOUNT environment explicitly, or use the staged Directory inputs. The staged examples use their own prepared directory. An invalid automatic root can block any container command, including helper help.",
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
          "doc": "Purpose: Print bakta_proteins 1.12.2.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_proteins 1.12.2. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_proteins 1.12.2. Read stdout without supplying a database or input.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotation_files"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "annotation_files",
            "label": "Named annotation files",
            "doc": "For a prefix panel, look for panel.tsv, panel.inference.tsv, panel.hypotheticals.tsv, panel.faa, panel.json and panel.log. Protein JSON has a features collection and cannot feed the genome re-export or plot forms. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. The ordinary protein TSV's COG column puts sorted COG identifiers first, followed by sorted category labels. The hypothetical TSV can have fewer fields than its header. With nonzero archived mass and pI, the released writer emitted just ID, length and mass under a five-column header. Check the data row width before reading pI or Pfam. For the same record ID consult the protein output prefix.json, features[].seq_stats.isoelectric_point and features[].db_xrefs when present. Read features[].seq_stats.molecular_weight in daltons; the TSV mass uses kDa.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
          "doc": "Purpose: Print bakta_io 1.12.2.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_io 1.12.2. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_io 1.12.2. Read stdout without supplying a database or input.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "exchange_files",
            "label": "Named exchange files",
            "doc": "Look for prefix.tsv, .inference.tsv, .hypotheticals.tsv, .gff3, .gbff, .embl, .fna, .ffn, .faa, .hypotheticals.faa, .txt and .reconstruction.log. Inspect the TXT summary and IDs in the FNA/GFF3/GenBank/EMBL outputs. With no annotated features, valid FAA and FFN files may have zero bytes. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "doc": "Draw PNG and SVG for all or selected sequences. Use a pre-existing Bakta genome result JSON, optionally compressed. Choose a report with at least one sequence, its bases and record metadata, a features array (which can be empty), the genome object, run timestamps and version/database metadata. The JSON from bakta_proteins has a different layout. A FASTA file or arbitrary JSON cannot stand in for this saved report. This plotting program does not read the summary stats object. No production database is required for this operation. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files. In 1.12.2 both short-sequence GC track functions handle a one-base record. The release drew PNG and SVG for the saved one-base example.",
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
          "doc": "Purpose: Print bakta_plot 1.12.2.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_plot 1.12.2. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_plot 1.12.2. Read stdout without supplying a database or input.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "figures",
            "label": "Named figures",
            "doc": "Whole-report plots use prefix.png and prefix.svg. Selected reports append a suffix of matched selectors before .png/.svg. When a selection matches nothing, the figure array may be empty despite exit 0. More than 20 sequences in a plot are clipped to the 20 longest. CWL collects matching, non-hidden files in its job root and one immediate non-hidden subdirectory. For portable jobs, use a new simple relative output directory or omit --output. An absolute destination, further nesting or a hidden prefix needs separate retrieval. Use a fresh workspace to avoid stale files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "doc": "Read the help for the database manager shipped with Bakta 1.12.2. This Bakta expects a schema 6 database. Choose a named subcommand help to inspect its inputs and side effects. An extracted, compatible database is needed by the two annotation commands. Stored genome JSON exchange and drawing work independently.",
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
          "doc": "Purpose: Print bakta_db 1.12.2.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print bakta_db 1.12.2. Read stdout without supplying a database or input.",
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
                "doc": "Print bakta_db 1.12.2. Read stdout without supplying a database or input.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status. A failed run can already have created an output directory or log.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "id": "#fixed-database",
      "class": "CommandLineTool",
      "label": "Prepare or audit the fixed database resource",
      "doc": "Choose a read-only plan, a full integrity audit, or explicit installation of Bakta DB 6.0 with the pinned 2026-08-07.1 companion snapshot. Light and full are different data selections. The helper never chooses one for you. For installation prepare a physical parent directory that is not group/world writable and an explicit writable backend bind. Disable automatic mounting while creating a new root. A new root receives manifest.json, FILES, READY and RESOURCE_LICENSE.txt. The parent also holds private cache and lock files. A matching existing root is fully verified and reused. Another selection is refused. Use a new versioned root for repair. The source-dir task imports previously acquired exact official files by name; all checksums remain enforced. The default network task reads the pinned URLs and can resume private partial files. Corrupt complete cache fails closed. Planning and integrity checks were tested offline on synthetic metadata. Real resource installation and scientific suitability were not tested. The operational install paths are described from the exact helper source and their arguments checked without executing installation.",
      "baseCommand": [
        "taf-bakta",
        "bakta-download-db-6.0"
      ],
      "inputs": [
        {
          "id": "db_root",
          "label": "Versioned database root",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "prefix": "--db-root",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the prepared root to audit or the new root to create.\nValue: A backend-visible directory path as text. The parent must already exist for installation.\nIf omitted: Required except for --help.\nConditions: For --verify it must already be a complete prepared resource. For installation it must be absent or exactly match the selected fixed resource. A read-only /bakta-db mount is suitable for audit, not creation.\nExample: prepared-db",
          "taffish:cli": {
            "origin": "local",
            "long": "--db-root"
          }
        },
        {
          "id": "kind",
          "label": "Database selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the fixed light or full database inputs.\nValue: light selects db-light.tar.xz; full selects db.tar.xz with a substantially larger storage requirement.\nIf omitted: Required for planning and installation. --verify obtains the selection from the stored manifest.\nConditions: Choose explicitly. The fixed helper supports only light and full.\nExample: light",
          "taffish:cli": {
            "origin": "local",
            "long": "--type"
          }
        },
        {
          "id": "dry_run",
          "label": "Print the acquisition plan",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--dry-run"
          },
          "doc": "Purpose: Describe the chosen resource and its fixed inputs without creating a root or downloading files.\nValue: A switch taking no value.\nIf omitted: The non-verify path attempts installation.\nConditions: Provide --db-root and --type. --verify takes precedence if both switches are given.\nExample: Enable --dry-run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry-run"
          }
        },
        {
          "id": "verify",
          "label": "Audit every stored resource byte",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--verify"
          },
          "doc": "Purpose: Check manifest identity, inventory, modes, sizes and all file hashes in an existing resource.\nValue: A switch taking no value.\nIf omitted: Use --dry-run for a plan or explicitly choose an installation task.\nConditions: Requires --db-root. No network or write access to the root is needed. It takes precedence over --dry-run, --type and --source-dir after argument parsing.\nExample: Enable --verify.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verify"
          }
        },
        {
          "id": "source_dir",
          "label": "Directory of acquired official inputs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--source-dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import the fixed input files from a readable local directory instead of fetching them.\nValue: One existing Directory containing the exact official filenames shown in the plan.\nIf omitted: Installation retrieves uncached inputs from the fixed HTTPS sources.\nConditions: Used only by installation. Existing completed cache is reused after verification; a conflicting partial cache is refused. Bind the source and destination separately as needed.\nExample: official-inputs",
          "taffish:cli": {
            "origin": "local",
            "long": "--source-dir"
          }
        },
        {
          "id": "reserve_gib",
          "label": "Additional free space reserve",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--reserve-gib"
          },
          "doc": "Purpose: Keep this extra storage reserve in the installer space calculation.\nValue: A number in GiB, at least 1. The helper converts it to bytes.\nIf omitted: The native helper uses 1 GiB. This form does not fill that default.\nConditions: The lower bound is checked even for a plan or audit. A plan does not measure available disk space.\nExample: 1.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--reserve-gib"
          }
        },
        {
          "id": "help",
          "label": "Read fixed resource help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the helper options.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Plans print JSON. Audit and successful installation print a short status line. Read stderr and the exit status on failure.",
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
          "doc": "Plans print JSON. Audit and successful installation print a short status line. Read stderr and the exit status on failure."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and errors go to stderr. Invalid parameters and resource checks return 2. Help exits zero."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "verify"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "allowed-kind",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "kind"
                  },
                  "value": "light"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "kind"
                  },
                  "value": "full"
                }
              ]
            },
            "doc": "Choose the native light or full value.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "kind"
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
            }
          },
          {
            "key": "minimum-reserve",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "reserve_gib"
              },
              "value": 1
            },
            "doc": "The helper requires at least 1 GiB reserve.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reserve_gib"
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
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read fixed resource help",
            "doc": "Read the helper options. No root is required. Read stdout.",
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
                "doc": "Read the helper options. No root is required. Read stdout.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "plan",
            "label": "Read a fixed acquisition plan",
            "doc": "Give a proposed root, select light or full and enable --dry-run. No input files or stdin are needed. Read the JSON selection, filenames, sizes, checksums, attribution and recovery notes from stdout. The destination is not created.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "dry_run"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a proposed root, select light or full and enable --dry-run. No input files or stdin are needed. Read the JSON selection, filenames, sizes, checksums, attribution and recovery notes from stdout. The destination is not created.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "prepared-db"
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "light"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "full-plan",
                "doc": "Inspect the full selection with an explicit extra reserve.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "prepared-full"
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "full"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reserve_gib"
                    },
                    "value": 1.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plan",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "kind"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dry_run"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "verify"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "verify",
            "label": "Audit a prepared fixed resource",
            "doc": "Give an existing root produced by this helper and enable --verify. No type, stdin or network is needed. A successful full audit prints verified, the fixed identity and its light/full selection. Failure returns 2 with a diagnostic. No scientific content validation is implied.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "verify"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "verify"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an existing root produced by this helper and enable --verify. No type, stdin or network is needed. A successful full audit prints verified, the fixed identity and its light/full selection. Failure returns 2 with a diagnostic. No scientific content validation is implied.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "prepared-db"
                  },
                  {
                    "ref": {
                      "input": "verify"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-verify",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db_root"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "verify"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "install-network",
            "label": "Install from fixed online sources",
            "doc": "Choose light or full and a new versioned root under a prepared writable physical parent. Leave stdin unused. Configure a writable bind and TAFFISH_BAKTA_DB_AUTO_MOUNT=0. This task requires access to the pinned HTTPS sources for uncached inputs. Inspect the root and stderr progress; allow about 9 GiB for light or 132 GiB for full with the default reserve. Those are conservative planning figures from the tagged help. This task was checked by source and argv transport only.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose light or full and a new versioned root under a prepared writable physical parent. Leave stdin unused. Configure a writable bind and TAFFISH_BAKTA_DB_AUTO_MOUNT=0. This task requires access to the pinned HTTPS sources for uncached inputs. Inspect the root and stderr progress; allow about 9 GiB for light or 132 GiB for full with the default reserve. Those are conservative planning figures from the tagged help. This task was checked by source and argv transport only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "prepared-db"
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "light"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-install-network",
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
                            "input": "db_root"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "kind"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "dry_run"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "verify"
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
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "source_dir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "resource"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "install-local",
            "label": "Install from previously acquired fixed inputs",
            "doc": "Use the plan to obtain every exact official filename in a local directory, then provide that Directory, an explicit selection and a destination root. The destination parent and writable bind requirements are the same as online installation. No stdin is used. The helper checks each imported file and creates the resource and its provenance. This path was checked by source and argv transport only.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "source_dir"
              },
              {
                "input": "reserve_gib"
              }
            ],
            "common": [
              {
                "input": "db_root"
              },
              {
                "input": "kind"
              },
              {
                "input": "source_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the plan to obtain every exact official filename in a local directory, then provide that Directory, an explicit selection and a destination root. The destination parent and writable bind requirements are the same as online installation. No stdin is used. The helper checks each imported file and creates the resource and its provenance. This path was checked by source and argv transport only.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db_root"
                    },
                    "value": "prepared-db"
                  },
                  {
                    "ref": {
                      "input": "kind"
                    },
                    "value": "light"
                  },
                  {
                    "ref": {
                      "input": "source_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "official-inputs"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-install-local",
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
                            "input": "db_root"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "kind"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "dry_run"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "verify"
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
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "source_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "resource"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Plans print JSON. Audit and successful installation print a short status line. Read stderr and the exit status on failure.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and errors go to stderr. Invalid parameters and resource checks return 2. Help exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "resource",
            "label": "Prepared resource and private cache",
            "doc": "An install creates or reuses the explicit root after verification. New files stay under that root; private .<root>.cache, .<root>.lock and transient staging live in its parent. Interrupted work can retain cache or partial files for retry. A plan and --verify create no resource files. This CWL document does not collect the external database directory.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "id": "#viewer",
      "class": "CommandLineTool",
      "label": "Open the local Bakta result viewer",
      "doc": "Start the foreground HTTP service, then open its printed localhost URL and select an existing Bakta genome result JSON in the browser. The file is selected in the browser, not passed as a CLI input. Obtain it from a completed Bakta run or an existing saved result; the viewer does not annotate sequences. The package contains the local viewing components of Bakta Web UI 1.4.0. Files stay in the browser. DbXref links need the Internet only when clicked. Use an interactive terminal for the generated service command and stop with Ctrl-C. A batch CWL runner waits until the foreground service stops and can treat the signal exit as failure. For Docker/Podman bind the service to 0.0.0.0 inside the container and publish only host loopback, for example TAFFISH_PODMAN_RUN_ARGS=\"-p 127.0.0.1:8765:8080\" with --port 8080 --host-port 8765. Apptainer shares the host network and should keep 127.0.0.1. Native ARM Apptainer is unsupported by this amd64-only release. The helper has no authentication or TLS. Browser rendering and the three-backend wrapper lifecycle were not exercised for this catalog description. The fixed helper HTTP and TERM behavior were exercised in the disconnected local carrier.",
      "baseCommand": [
        "taf-bakta",
        "bakta-viewer"
      ],
      "inputs": [
        {
          "id": "bind",
          "label": "Service listen address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "prefix": "--bind",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the address on which the service listens inside its network namespace.\nValue: 127.0.0.1 is loopback; 0.0.0.0 listens on container interfaces.\nIf omitted: Native default is 127.0.0.1.\nConditions: Use 0.0.0.0 only inside a container published to host loopback. Keep loopback for shared host networking.\nExample: 0.0.0.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind"
          }
        },
        {
          "id": "port",
          "label": "Service listen port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--port"
          },
          "doc": "Purpose: Choose the port used by the HTTP server.\nValue: An integer from 1024 through 65535.\nIf omitted: Native default is 8080.\nConditions: The port must be free in the service network namespace. Match the container side of any publication.\nExample: 8080",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "host_port",
          "label": "Port printed for the user",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Adjust the displayed URL and SSH tunnel to a different published host port.\nValue: An integer from 1024 through 65535, or 0 to fall back to the service port.\nIf omitted: The printed URL uses --port or its default.\nConditions: This changes the startup text only; configure the actual backend publication separately. Explicit zero also uses the service port.\nExample: 8765",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "ssh_host",
          "label": "Host in the tunnel example",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--ssh-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change the destination printed in the SSH command.\nValue: A hostname or user@host containing letters, digits, underscore, dot, @ or hyphen, and not starting with hyphen.\nIf omitted: Native default is xjp.\nConditions: Only the example text changes. The helper does not open an SSH connection.\nExample: user@server",
          "taffish:cli": {
            "origin": "local",
            "long": "--ssh-host"
          }
        },
        {
          "id": "log_dir",
          "label": "Persistent private log directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--log-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain HTTP logs in an explicitly prepared directory.\nValue: An existing backend-visible directory path, owned by the running UID with no group or other permission bits; use mode 0700.\nIf omitted: The helper creates a private temporary directory and removes it when stopping.\nConditions: Configure an actual writable bind. An explicit directory and its logs remain after stop. Do not use the read-only database bind for logs.\nExample: viewer-logs",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-dir"
          }
        },
        {
          "id": "help",
          "label": "Read viewer help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the service options without starting it.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Prints starting, the host URL, an SSH tunnel example, Ctrl-C and the log directory; then ready after binding. Stopping prints stopped.",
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
          "doc": "Prints starting, the host URL, an SSH tunnel example, Ctrl-C and the log directory; then ready after binding. Stopping prints stopped."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "HTTP requests go to a private log file. Argument and startup failures go to stderr. Ctrl-C is 130 and TERM is 143 in the helper."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                "input": "bind"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "ssh_host"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "allowed-bind",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind"
                  },
                  "value": "127.0.0.1"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind"
                  },
                  "value": "0.0.0.0"
                }
              ]
            },
            "doc": "Use one of the two native addresses.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bind"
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
            }
          },
          {
            "key": "port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Use an unprivileged valid service port.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "port"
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
            }
          },
          {
            "key": "host-port-range",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "host_port"
                  },
                  "value": 0
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "ge",
                      "ref": {
                        "input": "host_port"
                      },
                      "value": 1024
                    },
                    {
                      "op": "le",
                      "ref": {
                        "input": "host_port"
                      },
                      "value": 65535
                    }
                  ]
                }
              ]
            },
            "doc": "Use zero for the service-port fallback or a valid unprivileged host port.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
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
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read viewer help",
            "doc": "Read the service options without starting it. No JSON or stdin is required. Read stdout.",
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
                "doc": "Read the service options without starting it. No JSON or stdin is required. Read stdout.",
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
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "loopback",
            "label": "Start on a shared host loopback address",
            "doc": "No CLI data input or mandatory option is needed. On a supported shared-network backend the native defaults listen on 127.0.0.1:8080. Open the printed URL and select your existing result in the browser. Stop with Ctrl-C. Leave stdin unused.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "ssh_host"
              },
              {
                "input": "log_dir"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No CLI data input or mandatory option is needed. On a supported shared-network backend the native defaults listen on 127.0.0.1:8080. Open the printed URL and select your existing result in the browser. Stop with Ctrl-C. Leave stdin unused.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "private-logs",
                "doc": "Use a pre-created private writable viewer-logs directory and display an alternate port and SSH destination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8081
                  },
                  {
                    "ref": {
                      "input": "ssh_host"
                    },
                    "value": "user@server"
                  },
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "viewer-logs"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-loopback",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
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
                              "input": "bind"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bind"
                          },
                          "value": "127.0.0.1"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "published-container",
            "label": "Start behind a loopback port publication",
            "doc": "Set bind to 0.0.0.0 and configure Docker/Podman host loopback publication separately. No CLI JSON or stdin is supplied. With default ports use -p 127.0.0.1:8080:8080. Open the printed URL, choose the result file in the browser and stop with Ctrl-C.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bind"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "ssh_host"
              },
              {
                "input": "log_dir"
              }
            ],
            "common": [
              {
                "input": "bind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set bind to 0.0.0.0 and configure Docker/Podman host loopback publication separately. No CLI JSON or stdin is supplied. With default ports use -p 127.0.0.1:8080:8080. Open the printed URL, choose the result file in the browser and stop with Ctrl-C.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind"
                    },
                    "value": "0.0.0.0"
                  }
                ]
              },
              {
                "key": "different-ports",
                "doc": "Publish 127.0.0.1:8765:8080 and display host port 8765.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind"
                    },
                    "value": "0.0.0.0"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8080
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 8765
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-published-container",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bind"
                      },
                      "value": "0.0.0.0"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints starting, the host URL, an SSH tunnel example, Ctrl-C and the log directory; then ready after binding. Stopping prints stopped.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "HTTP requests go to a private log file. Argument and startup failures go to stderr. Ctrl-C is 130 and TERM is 143 in the helper.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "service",
            "label": "Foreground local HTTP service",
            "doc": "Open the printed host URL and choose a saved result in the browser. No annotation output is created by starting the service. Stop with Ctrl-C. The optional private log directory persists; default logs are removed. Browser downloads are managed by the browser, not collected by this CWL job.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
      "id": "#smoke",
      "class": "CommandLineTool",
      "label": "Run a packaged offline check",
      "doc": "Choose exactly one named packaging check. The helper creates a private temporary directory and removes it on exit. It takes no user sequence data, database or stdin. core and meta use the bundled reduced test fixture and are packaging checks only. identity, dependencies, negative, resources and viewer are different check groups. This catalog exercised dependencies, negative, resources and viewer in its disconnected restored filesystem. identity fails there because archspec warns about the unavailable /proc/cpuinfo and the helper compares merged version output literally. That isolation boundary is recorded separately. core and meta were not executed for this description.",
      "baseCommand": [
        "taf-bakta",
        "bakta-smoke"
      ],
      "inputs": [
        {
          "id": "mode",
          "label": "Packaging check group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 0,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which self-contained package check to run.\nValue: identity checks versions, help, schema, provenance and dependencies; dependencies checks bundled executable versions; core and meta run small packaged annotation checks; negative rejects a missing database; resources inspects two acquisition plans; viewer checks local HTTP startup and TERM.\nIf omitted: A mode is required. There is no --help mode.\nConditions: Use exactly one listed name. Successful packaging checks do not validate production databases or scientific results.\nExample: dependencies"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A successful check prints PASS and its mode. The temporary working data and internal logs are removed.",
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
          "doc": "A successful check prints PASS and its mode. The temporary working data and internal logs are removed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A failing check prints bakta-smoke and an error and returns 1. An assertion can have no explanatory message. No mode or an unknown mode fails."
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
          "date": "2026-11-21",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md"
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
                "input": "mode"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "known-mode",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "identity"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "dependencies"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "core"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "meta"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "negative"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "resources"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "viewer"
                }
              ]
            },
            "doc": "Choose a listed packaged stage.",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "identity",
            "label": "Inspect package identity",
            "doc": "Set mode to identity. No user data or stdin is required. On success read PASS identity from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to identity. No user data or stdin is required. On success read PASS identity from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "identity"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-identity",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "identity"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "dependencies",
            "label": "Inspect dependency versions",
            "doc": "Set mode to dependencies. No user data or stdin is required. On success read PASS dependencies from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to dependencies. No user data or stdin is required. On success read PASS dependencies from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "dependencies"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dependencies",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "dependencies"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "core",
            "label": "Run the packaged core fixture",
            "doc": "Set mode to core. No user data or stdin is required. On success read PASS core from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to core. No user data or stdin is required. On success read PASS core from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "core"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-core",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "core"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "meta",
            "label": "Run the packaged meta fixture",
            "doc": "Set mode to meta. No user data or stdin is required. On success read PASS meta from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to meta. No user data or stdin is required. On success read PASS meta from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "meta"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-meta",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "meta"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "negative",
            "label": "Check rejection of a missing database",
            "doc": "Set mode to negative. No user data or stdin is required. On success read PASS negative from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to negative. No user data or stdin is required. On success read PASS negative from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "negative"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-negative",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "negative"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "resources",
            "label": "Inspect both fixed resource plans",
            "doc": "Set mode to resources. No user data or stdin is required. On success read PASS resources from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to resources. No user data or stdin is required. On success read PASS resources from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "resources"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resources",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "resources"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "viewer",
            "label": "Check local HTTP startup and shutdown",
            "doc": "Set mode to viewer. No user data or stdin is required. On success read PASS viewer from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set mode to viewer. No user data or stdin is required. On success read PASS viewer from stdout. Internal files are temporary; read the error and exit code on failure. See this entry for the tested scope and the identity isolation boundary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "viewer"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-viewer",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "viewer"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
                  "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A successful check prints PASS and its mode. The temporary working data and internal logs are removed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A failing check prints bakta-smoke and an error and returns 1. An assertion can have no explanatory message. No mode or an unknown mode fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bakta/blob/5c67812da9f71570477b39c838846764258ab0d0/docs/help.md",
              "https://ghcr.io/v2/taffish/bakta/manifests/sha256:e005c1e21ac350eb657bbb07b78a3a0bc97565c804d57002d6f381b016e83208"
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
