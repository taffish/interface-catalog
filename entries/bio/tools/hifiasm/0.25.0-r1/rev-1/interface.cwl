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
  "taffish:entryBasis": "This release has one upstream executable, hifiasm. Its assembly, help and version routes and the TAFFISH wrapper queries are covered. The assembly form lists the settings it models and directs experienced users to the native help for additional tuning.",
  "taffish:app": {
    "repository": "https://github.com/taffish/hifiasm",
    "name": "hifiasm",
    "version": "0.25.0-r1",
    "command": "taf-hifiasm"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an assembly task",
      "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples.",
      "baseCommand": [
        "taf-hifiasm",
        "hifiasm",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This native query writes help to standard error. The captured standard output is empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples.",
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
          "role": "mixed",
          "doc": "This native query writes help to standard error. The captured standard output is empty."
        },
        "stderr": {
          "role": "data",
          "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-07",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-help",
            "#package-version",
            "#upstream-version",
            "#assembly"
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
            "label": "Choose an assembly task",
            "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples.",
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
                "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples.",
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
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This native query writes help to standard error. The captured standard output is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read upstream options in capture.stderr. Choose the assembly form for HiFi, ONT simplex, trio, Hi-C, ultralong or self-scaffolding examples.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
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
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH wrapper help",
      "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths.",
      "baseCommand": [
        "taf-hifiasm",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read capture.stderr for any diagnostic from the query.",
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
          "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for any diagnostic from the query."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-07",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/help/stdout"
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
            "label": "Read the TAFFISH wrapper help",
            "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths.",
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
                "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths.",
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
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read capture.stdout for command dispatch, package-level flags, input modes and example output paths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for any diagnostic from the query.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/help/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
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
      "label": "Read the TAFFISH package version",
      "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version.",
      "baseCommand": [
        "taf-hifiasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read capture.stderr for any diagnostic from the query.",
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
          "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for any diagnostic from the query."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-07",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/version/stdout"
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
            "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version.",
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
                "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version.",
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
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read capture.stdout for the 0.25.0-r1 packaging identity and launcher version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for any diagnostic from the query.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/wrapper-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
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
      "id": "#upstream-version",
      "class": "CommandLineTool",
      "label": "Read the upstream binary version",
      "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout.",
      "baseCommand": [
        "taf-hifiasm",
        "hifiasm",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read capture.stderr for any diagnostic from the query.",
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
          "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for any diagnostic from the query."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-07",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/version/stdout"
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
            "label": "Read the upstream binary version",
            "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout.",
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
                "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout.",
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
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the installed upstream identifier 0.25.0-r726 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for any diagnostic from the query.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/version/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/src/main.taf"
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
      "id": "#assembly",
      "class": "CommandLineTool",
      "label": "Assemble long reads with hifiasm",
      "doc": "Choose the task that matches your sequencing inputs. The explicit executable name also supports an input filename as the first native operand. Use an output prefix in a writable directory. Inspect capture.stderr and the GFA segment records after the run.",
      "baseCommand": [
        "taf-hifiasm",
        "hifiasm"
      ],
      "inputs": [
        {
          "id": "reads",
          "label": "Primary long reads",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply the reads to assemble, in the order they should be read.\nValue: One or more files. Use PacBio HiFi FASTA or FASTQ, plain or gzip compressed. The ONT simplex preset takes FASTQ including per-base qualities.\nIf omitted: An assembly needs reads. Opening the help requires none.\nConditions: Pass the sample's primary long reads here. Put Hi-C mates, parental databases and auxiliary ultralong reads in their own fields.\nExample: reads.fq.gz or batch-a.fa followed by batch-b.fq.gz."
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the number of worker threads.\nValue: Positive integer counting CPU threads.\nIf omitted: The release help reports one thread.\nConditions: Choose a count within the CPUs allocated to the job.\nExample: 1 for the included short checks.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "bloom",
          "label": "Initial Bloom filter",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-f"
          },
          "doc": "Purpose: Choose the size of the initial k-mer Bloom filter, or disable it for a small data set.\nValue: Integer exponent in bits indexing the filter. The value 0 disables it.\nIf omitted: The native help reports 37.\nConditions: Memory and overhead depend on data size. The examples use 0 for the small fixtures.\nExample: 0 for an artificial short input.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "prefix",
          "label": "Output file prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the shared stem for graphs, diagnostics files and reusable caches.\nValue: A writable filename stem. With a directory component, create that directory first.\nIf omitted: The release uses hifiasm.asm in its working directory.\nConditions: Existing files with the same prefix may be reused or overwritten. Use a fresh relative prefix for a new sample. CWL collects files from its work directory and one immediate subdirectory.\nExample: sample.asm produces files starting with sample.asm.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "primary",
          "label": "Primary and alternate assembly",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--primary"
          },
          "doc": "Purpose: Request the primary/alternate graph layout.\nValue: A switch taking no value.\nIf omitted: Without another phasing mode, the default layout includes the primary graph and two partially phased contig graphs.\nConditions: For primary/alternate output with default purging, expect <prefix>.p_ctg.gfa and <prefix>.a_ctg.gfa. The alternate graph may have few or no segments.\nExample: Enable --primary for a primary and alternate pair.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary"
          }
        },
        {
          "id": "purge",
          "label": "Duplicate purging level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-l"
          },
          "doc": "Purpose: Choose how aggressively haplotigs are removed.\nValue: 0 disables purging. 1 purges contained haplotigs. 2 purges additional haplotigs and 3 is the most aggressive level.\nIf omitted: The release uses 3 for ordinary assembly and 0 for trio mode.\nConditions: Trio mode accepts 0 or 1. With unassisted reads and -l 0, inspect the .bp.p_ctg.gfa and .bp.a_ctg.gfa pair.\nExample: 0 for the unpurged example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "ont",
          "label": "ONT simplex preset",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--ont"
          },
          "doc": "Purpose: Select the ONT R10 simplex assembly preset for the primary long reads.\nValue: A switch taking no value.\nIf omitted: The primary reads are treated as HiFi reads.\nConditions: Supply FASTQ with quality values. This differs from supplying supplemental ultralong reads alongside primary HiFi reads.\nExample: Enable --ont for reads.fq.gz prepared as ONT simplex FASTQ.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ont"
          }
        },
        {
          "id": "hic1",
          "label": "Hi-C mate 1",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--h1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the first end of a matched Hi-C library to assist phasing.\nValue: One Hi-C mate-1 FASTQ file, optionally gzip compressed.\nIf omitted: With both mate fields absent the assembler runs without Hi-C phasing.\nConditions: Also supply mate 2 from the same library in matching read order. A single mate yields an error diagnostic and no graph. Use filenames without commas in these options.\nExample: hic-r1.fq.gz with hic-r2.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--h1"
          }
        },
        {
          "id": "hic2",
          "label": "Hi-C mate 2",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--h2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the second end of the matched Hi-C library.\nValue: One Hi-C mate-2 FASTQ file, optionally gzip compressed.\nIf omitted: With both mates absent the assembler runs without Hi-C phasing.\nConditions: Pair with mate 1 from the same library in matching read order. A single mate yields an error diagnostic and no graph. Use filenames without commas in these options.\nExample: hic-r2.fq.gz with hic-r1.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--h2"
          }
        },
        {
          "id": "parent1",
          "label": "First parental k-mer database",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign the first parent's counted k-mers to haplotype 1 during trio binning.\nValue: A precomputed paternal or haplotype-1 yak binary k-mer dump.\nIf omitted: A single dump on its own produced ordinary .bp graphs. Paired read-name lists are a separate trio input route.\nConditions: For k-mer-based trio binning give both parental dumps in their intended order and the child's long reads as primary input.\nExample: parent1.yak with parent2.yak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1"
          }
        },
        {
          "id": "parent2",
          "label": "Second parental k-mer database",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign the second parent's counted k-mers to haplotype 2 during trio binning.\nValue: A precomputed maternal or haplotype-2 yak binary k-mer dump.\nIf omitted: A single dump on its own produced ordinary .bp graphs. Paired read-name lists are a separate trio input route.\nConditions: For k-mer-based trio binning give both parental dumps in their intended order and the child's primary long reads.\nExample: parent2.yak with parent1.yak.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2"
          }
        },
        {
          "id": "names1",
          "label": "First haplotype's read names",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "-3",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Identify primary reads already assigned to the first haplotype.\nValue: A plain text list, one primary-read identifier per line, matching names in the input files.\nIf omitted: Without a pair of lists there is no read-name-based trio assignment in the tested name-only route.\nConditions: Pair with the second haplotype list. One list by itself produced the ordinary .bp graphs.\nExample: parent1.txt with parent2.txt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-3"
          }
        },
        {
          "id": "names2",
          "label": "Second haplotype's read names",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "-4",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Identify primary reads already assigned to the second haplotype.\nValue: A plain text list, one primary-read identifier per line, matching names in the input files.\nIf omitted: Without a pair of lists there is no read-name-based trio assignment in the tested name-only route.\nConditions: Pair with the first haplotype list. Preserve the intended order of the haplotypes.\nExample: parent2.txt with parent1.txt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-4"
          }
        },
        {
          "id": "ul",
          "label": "Auxiliary ultralong reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--ul",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add independent ultralong reads for hybrid assembly alongside primary HiFi reads.\nValue: One ultralong read file. The verified case uses gzip-compressed FASTQ.\nIf omitted: The assembler uses the primary reads without ultralong integration.\nConditions: Keep the primary reads in the reads list. Use a filename without commas in this option. Additional indexes may be written alongside the usual caches.\nExample: ul.fq.gz alongside reads.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ul"
          }
        },
        {
          "id": "scaffold",
          "label": "Self-scaffolding",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--dual-scaf"
          },
          "doc": "Purpose: Use homology across the two haplotype assemblies during scaffolding.\nValue: A switch taking no value.\nIf omitted: The assembler uses its ordinary contig layout.\nConditions: The same prefix is used for the resulting GFA graphs. Actual joins depend on the reads and graph.\nExample: Enable --dual-scaf when requesting self-scaffolding.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dual-scaf"
          }
        },
        {
          "id": "telomere",
          "label": "Telomere repeat motif",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--telo-m",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the assembler which 5-prime terminal repeat to look for.\nValue: A sequence giving the terminal motif appropriate to the data.\nIf omitted: The native help lists no default motif.\nConditions: A motif can be supplied for self-scaffolding. Its presence alone does not establish a complete chromosome assembly.\nExample: CCCTAA is the example in the release help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--telo-m"
          }
        },
        {
          "id": "ignore",
          "label": "Recompute corrections and overlaps",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-i"
          },
          "doc": "Purpose: Ignore saved read corrections and overlaps for this prefix and read the primary inputs again.\nValue: A switch taking no value.\nIf omitted: A direct invocation with a matching prefix can load saved corrected reads and overlaps.\nConditions: Use when repeating a prefix after changing primary input. A fresh CWL working directory starts independently and this form has no cache-import port.\nExample: Enable -i to recompute from the supplied reads.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Assembly data are written to prefix-named files. capture.stdout is normally empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "The assembler reports progress and diagnostics in capture.stderr. Check for [ERROR] and open the expected GFA even when the exit status is zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "graphs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Assembly graphs",
          "doc": "GFA segment and graph records for raw and processed unitigs and mode-specific contigs. .noseq.gfa companions omit the sequence. The number of segments depends on the data and can be zero.",
          "outputBinding": {
            "glob": [
              "*.gfa",
              "*/*.gfa"
            ]
          }
        },
        {
          "id": "lowq",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Low-consistency regions",
          "doc": "BED intervals for regions marked by the native inconsistency threshold. A reported BED may be empty.",
          "outputBinding": {
            "glob": [
              "*.bed",
              "*/*.bed"
            ]
          }
        },
        {
          "id": "caches",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Corrected reads, overlaps and phasing intermediates",
          "doc": "Keep the .ec.bin, .ovlp.source.bin and .ovlp.reverse.bin files with the matching prefix for native reuse. Hi-C and ultralong modes create additional indexes. The auxiliary .re.uidx.ucr.bin was empty in the tested ultralong runs. Trio can write .hap1.phase.bin and .hap2.phase.bin containing assigned read names, with the source path on the first line.",
          "outputBinding": {
            "glob": [
              "*.bin",
              "*/*.bin"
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
          "doc": "Assembly data are written to prefix-named files. capture.stdout is normally empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The assembler reports progress and diagnostics in capture.stderr. Check for [ERROR] and open the expected GFA even when the exit status is zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Advanced input settings listed by the native short help: --b-cov, --chem-c, --chem-f, --ctg-n, --f-perturb, --h-cov, --hg-size, --hom-cov, --l-msjoin, --lowQ, --m-rate, --max-kocc, --n-hap, --n-perturb, --n-weight, --path-max, --path-min, --purge-max, --rl-cut, --s-base, --sc-cut, --scaf-gap, --seed, --t-occ, --telo-d, --telo-p, --telo-s, --trio-dual, --ul-cut, --ul-rate, --ul-tip, -D, -N, -O, -a, -c, -d, -k, -m, -n, -p, -r, -s, -u, -w, -x, -y, -z. See the release manual for additional tuning.",
          "This form stages one file per Hi-C mate and one auxiliary ultralong file. The native options also accept comma-separated lists. Multiple primary read files are supported directly.",
          "A pre-existing cache set cannot be imported through a typed port in this form."
        ],
        "missingOutputs": [
          "External, hidden, deeper nested or differently suffixed files need separate retrieval. No cache directory is staged automatically."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-07",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr"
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
                "input": "reads"
              },
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "primary"
              },
              {
                "input": "purge"
              },
              {
                "input": "ont"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              },
              {
                "input": "ul"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "telomere"
              },
              {
                "input": "ignore"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-or-more-primary-reads",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "reads"
              },
              "min": 1
            },
            "doc": "Supply at least one file of primary long reads.",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ]
          },
          {
            "key": "hic-needs-second",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "hic2"
              }
            },
            "doc": "Hi-C phasing requires the matching mate-2 file.",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "hic1"
              }
            }
          },
          {
            "key": "hic-needs-first",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "hic1"
              }
            },
            "doc": "Hi-C phasing requires the matching mate-1 file.",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "hic2"
              }
            }
          },
          {
            "key": "purge-levels",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "The release accepts purge levels 0, 1, 2 and 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "purge"
              }
            }
          },
          {
            "key": "trio-purge-level",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "purge"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "When using both parental dumps or both assigned-name lists, an explicit purge level must be 0 or 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "parent1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "parent2"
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
                            "input": "names1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "names2"
                          }
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "purge"
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "assemble",
            "label": "Assemble HiFi reads",
            "doc": "Supply the long reads. The examples use one thread and disable the initial Bloom filter for the small fixture. With the default prefix, open hifiasm.asm.bp.p_ctg.gfa and the two .bp.hap*.p_ctg.gfa graphs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "reads"
              },
              {
                "input": "prefix"
              },
              {
                "input": "primary"
              },
              {
                "input": "purge"
              },
              {
                "input": "ont"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              },
              {
                "input": "ul"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "ignore"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the long reads. The examples use one thread and disable the initial Bloom filter for the small fixture. With the default prefix, open hifiasm.asm.bp.p_ctg.gfa and the two .bp.hap*.p_ctg.gfa graphs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "two-batches",
                "doc": "Supply two primary files in order, one plain FASTA and one compressed FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "split"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "batch-a.fa"
                      },
                      {
                        "class": "File",
                        "location": "batch-b.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "spaces",
                "doc": "Use an input filename and output prefix containing spaces.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "draft sample"
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads sample.fq.gz"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assemble",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "ont"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ont"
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
                              "input": "primary"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "primary"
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
                          "input": "purge"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names2"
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
                          "input": "ul"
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
                              "input": "scaffold"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scaffold"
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
                              "input": "ignore"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ignore"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/fresh/argv.json"
            ]
          },
          {
            "key": "primary-alternate",
            "label": "Produce primary and alternate graphs",
            "doc": "Select the primary switch and give the reads. Open primary.p_ctg.gfa for the primary assembly and primary.a_ctg.gfa for alternate sequence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "primary"
              },
              {
                "input": "reads"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "primary"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the primary switch and give the reads. Open primary.p_ctg.gfa for the primary assembly and primary.a_ctg.gfa for alternate sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "primary"
                  },
                  {
                    "ref": {
                      "input": "primary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-primary-alternate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "primary"
                      },
                      "value": true
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names2"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/primary/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/primary/fresh/argv.json"
            ]
          },
          {
            "key": "unpurged",
            "label": "Keep duplicate haplotigs",
            "doc": "Set the purge level to 0 and give long reads. With the inbred prefix inspect inbred.bp.p_ctg.gfa and inbred.bp.a_ctg.gfa. The alternate graph may contain no segments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "purge"
              },
              {
                "input": "reads"
              },
              {
                "input": "primary"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "purge"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set the purge level to 0 and give long reads. With the inbred prefix inspect inbred.bp.p_ctg.gfa and inbred.bp.a_ctg.gfa. The alternate graph may contain no segments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "inbred"
                  },
                  {
                    "ref": {
                      "input": "purge"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-unpurged",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "purge"
                      },
                      "value": 0
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "primary"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "primary"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "hic2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "parent2"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "names2"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/unpurged/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/unpurged/fresh/argv.json"
            ]
          },
          {
            "key": "ont-simplex",
            "label": "Assemble ONT R10 simplex FASTQ",
            "doc": "Enable the ONT preset and provide basecalled long FASTQ reads with quality scores. Under the ont prefix inspect the primary and two .bp haplotype contig graphs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ont"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ont"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable the ONT preset and provide basecalled long FASTQ reads with quality scores. Under the ont prefix inspect the primary and two .bp haplotype contig graphs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "ont"
                  },
                  {
                    "ref": {
                      "input": "ont"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-ont-simplex",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ont"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/ont/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/ont/fresh/argv.json"
            ]
          },
          {
            "key": "hic-phasing",
            "label": "Phase with Hi-C mate pairs",
            "doc": "Supply primary long reads and both ends of the same Hi-C library. Inspect pairs.hic.hap1.p_ctg.gfa and pairs.hic.hap2.p_ctg.gfa for the two haplotypes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply primary long reads and both ends of the same Hi-C library. Inspect pairs.hic.hap1.p_ctg.gfa and pairs.hic.hap2.p_ctg.gfa for the two haplotypes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "pairs"
                  },
                  {
                    "ref": {
                      "input": "hic1"
                    },
                    "value": {
                      "class": "File",
                      "location": "hic-r1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "hic2"
                    },
                    "value": {
                      "class": "File",
                      "location": "hic-r2.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-hic-phasing",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hic1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hic2"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/hic/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/hic/fresh/argv.json"
            ]
          },
          {
            "key": "trio-binning",
            "label": "Phase with two parental databases",
            "doc": "Supply primary long reads from the offspring and the two parental .yak databases. Inspect family.dip.hap1.p_ctg.gfa and family.dip.hap2.p_ctg.gfa.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "reads"
              },
              {
                "input": "purge"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "parent1"
              },
              {
                "input": "parent2"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply primary long reads from the offspring and the two parental .yak databases. Inspect family.dip.hap1.p_ctg.gfa and family.dip.hap2.p_ctg.gfa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "family"
                  },
                  {
                    "ref": {
                      "input": "parent1"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent1.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "parent2"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent2.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "trio-light",
                "doc": "Choose light purging with both parental databases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trio-light"
                  },
                  {
                    "ref": {
                      "input": "parent1"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent1.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "parent2"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent2.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "purge"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reads.fq.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "trio-names",
                "doc": "Supply both parental databases and both lists of assigned read names for the same offspring.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "trio-names"
                  },
                  {
                    "ref": {
                      "input": "parent1"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent1.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "parent2"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent2.yak"
                    }
                  },
                  {
                    "ref": {
                      "input": "names1"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent1.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "names2"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent2.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-trio-binning",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "parent1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "parent2"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/trio/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/trio/fresh/argv.json"
            ]
          },
          {
            "key": "trio-read-names",
            "label": "Phase with two lists of assigned read names",
            "doc": "Supply long reads and a text list of primary read names for each haplotype. The two lists suffice for this mode. Inspect two-name-lists.dip.hap1.p_ctg.gfa and two-name-lists.dip.hap2.p_ctg.gfa.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              },
              {
                "input": "reads"
              },
              {
                "input": "purge"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "names1"
              },
              {
                "input": "names2"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply long reads and a text list of primary read names for each haplotype. The two lists suffice for this mode. Inspect two-name-lists.dip.hap1.p_ctg.gfa and two-name-lists.dip.hap2.p_ctg.gfa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "two-name-lists"
                  },
                  {
                    "ref": {
                      "input": "names1"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent1.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "names2"
                    },
                    "value": {
                      "class": "File",
                      "location": "parent2.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-trio-read-names",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names2"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/argv.json"
            ]
          },
          {
            "key": "ultralong",
            "label": "Add ultralong reads to HiFi assembly",
            "doc": "Supply HiFi long reads and a separate ultralong FASTQ as supporting input. Inspect hybrid.bp.p_ctg.gfa and the haplotype graphs. The binary files include ultralong-specific indexes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ul"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ul"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply HiFi long reads and a separate ultralong FASTQ as supporting input. Inspect hybrid.bp.p_ctg.gfa and the haplotype graphs. The binary files include ultralong-specific indexes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "hybrid"
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-ultralong",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ul"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/ul/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/ul/fresh/argv.json"
            ]
          },
          {
            "key": "self-scaffold",
            "label": "Self-scaffold with a terminal repeat",
            "doc": "Enable self-scaffolding and, when known for the sample, give its 5-prime repeat motif. Inspect the resulting scaf.bp.hap1.p_ctg.gfa and scaf.bp.hap2.p_ctg.gfa.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "telomere"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "telomere"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable self-scaffolding and, when known for the sample, give its 5-prime repeat motif. Inspect the resulting scaf.bp.hap1.p_ctg.gfa and scaf.bp.hap2.p_ctg.gfa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "scaf"
                  },
                  {
                    "ref": {
                      "input": "scaffold"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "telomere"
                    },
                    "value": "CCCTAA"
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-self-scaffold",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scaffold"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/scaffold/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/scaffold/fresh/argv.json"
            ]
          },
          {
            "key": "combined",
            "label": "Combine Hi-C, ultralong reads and self-scaffolding",
            "doc": "Give HiFi primary reads, a matched pair of Hi-C files, ultralong reads, the self-scaffolding switch and a chosen terminal motif. Inspect integrated.hic.hap1.p_ctg.gfa and its haplotype-2 partner.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "telomere"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "ul"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "scaffold"
              },
              {
                "input": "telomere"
              },
              {
                "input": "hic1"
              },
              {
                "input": "hic2"
              },
              {
                "input": "ul"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give HiFi primary reads, a matched pair of Hi-C files, ultralong reads, the self-scaffolding switch and a chosen terminal motif. Inspect integrated.hic.hap1.p_ctg.gfa and its haplotype-2 partner.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "integrated"
                  },
                  {
                    "ref": {
                      "input": "scaffold"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "telomere"
                    },
                    "value": "CCCTAA"
                  },
                  {
                    "ref": {
                      "input": "hic1"
                    },
                    "value": {
                      "class": "File",
                      "location": "hic-r1.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "hic2"
                    },
                    "value": {
                      "class": "File",
                      "location": "hic-r2.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "ul"
                    },
                    "value": {
                      "class": "File",
                      "location": "ul.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-combined",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hic1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hic2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ul"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scaffold"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "telomere"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/combined/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/combined/fresh/argv.json"
            ]
          },
          {
            "key": "recompute",
            "label": "Rebuild corrections and overlaps",
            "doc": "Enable recomputation and provide the primary reads. The native launcher can reuse prior caches at a matching prefix. This CWL example computes fresh caches and graphs in its own work directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ignore"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "threads"
              },
              {
                "input": "bloom"
              },
              {
                "input": "prefix"
              },
              {
                "input": "ignore"
              },
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable recomputation and provide the primary reads. The native launcher can reuse prior caches at a matching prefix. This CWL example computes fresh caches and graphs in its own work directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "bloom"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "fresh"
                  },
                  {
                    "ref": {
                      "input": "ignore"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reads"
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
                "key": "select-recompute",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "count",
                      "ref": {
                        "input": "reads"
                      },
                      "min": 1
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ignore"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/recompute/fresh/argv.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "graphs",
              "lowq",
              "caches"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/recompute/fresh/argv.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Assembly data are written to prefix-named files. capture.stdout is normally empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The assembler reports progress and diagnostics in capture.stderr. Check for [ERROR] and open the expected GFA even when the exit status is zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ]
          },
          {
            "key": "graphs",
            "label": "Assembly graphs",
            "doc": "GFA segment and graph records for raw and processed unitigs and mode-specific contigs. .noseq.gfa companions omit the sequence. The number of segments depends on the data and can be zero.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "output": "graphs"
          },
          {
            "key": "lowq",
            "label": "Low-consistency regions",
            "doc": "BED intervals for regions marked by the native inconsistency threshold. A reported BED may be empty.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "output": "lowq"
          },
          {
            "key": "caches",
            "label": "Corrected reads, overlaps and phasing intermediates",
            "doc": "Keep the .ec.bin, .ovlp.source.bin and .ovlp.reverse.bin files with the matching prefix for native reuse. Hi-C and ultralong modes create additional indexes. The auxiliary .re.uidx.ucr.bin was empty in the tested ultralong runs. Trio can write .hap1.phase.bin and .hap2.phase.bin containing assigned read names, with the source path on the first line.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/own-help/stderr",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-help-01/man/stdout",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/pairing/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/jobs/default/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/two-name-lists/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/names-purge-three/result.json",
              "../../../../../../logs/bio/tools/hifiasm/0.25.0-r1/rev-1/native-data-01/extra/purge-four/result.json"
            ],
            "output": "caches"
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
