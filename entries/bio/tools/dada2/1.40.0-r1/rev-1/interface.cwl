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
  "taffish:entryBasis": "This release exposes the DADA2 R package through project R scripts and an R console, plus its own runtime-inventory helper. The launcher also exposes package help, version and compilation. Named scripts, finite Rscript input and a short expression have distinct input contracts. The R package functions are called inside project code. The QA script belongs to the package tests. General R administration and other installed packages have their own documentation.",
  "taffish:app": {
    "repository": "https://github.com/taffish/dada2",
    "name": "dada2",
    "version": "1.40.0-r1",
    "command": "taf-dada2"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose how to use DADA2",
      "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem.",
      "baseCommand": [
        "taf-dada2",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Diagnostics are available in captured stderr.",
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
          "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Diagnostics are available in captured stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#project",
            "#stdin-program",
            "#expression",
            "#console",
            "#runtime-info",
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
            "label": "Choose how to use DADA2",
            "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem.",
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
                "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem.",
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
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Use --help or -h for this package help. A bare taf-dada2 calls Rscript without a program and prints usage with status 1 on this release. Choose a named project script for repeatable analyses, a finite program stream for piped R source, or a terminal for an interactive DADA2 session. The version query identifies the TAFFISH package. Runtime information lists the installed R ecosystem.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Diagnostics are available in captured stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required.",
      "baseCommand": [
        "taf-dada2",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Diagnostics are available in captured stderr.",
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
          "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Diagnostics are available in captured stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/version/stdout"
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
            "label": "Read the TAFFISH package version",
            "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required.",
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
                "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required.",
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
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the command, package name, complete version 1.40.0-r1, kind and repository on stdout. The wrapper also accepts -v. No project inputs or running container are required.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Diagnostics are available in captured stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the default launcher",
      "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview.",
      "baseCommand": [
        "taf-dada2",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Diagnostics are available in captured stderr.",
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
          "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Diagnostics are available in captured stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "At a terminal, --compile can also preview explicit project arguments. This form previews the default command."
        ],
        "missingOutputs": [],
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
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/compile/stdout"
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
            "label": "Preview the default launcher",
            "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview.",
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
                "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview.",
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
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell program for the default Rscript command to stdout. To inspect a particular project at a terminal, append Rscript and its script name after --compile. No R code runs during this preview.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Diagnostics are available in captured stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#runtime-info",
      "class": "CommandLineTool",
      "label": "List installed component versions",
      "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table.",
      "baseCommand": [
        "taf-dada2",
        "dada2-runtime-info"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Diagnostics are available in captured stderr.",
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
          "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Diagnostics are available in captured stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/runtime/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/runtime/stdout"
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
            "label": "List installed component versions",
            "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table.",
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
                "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table.",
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
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/runtime/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Run the packaging helper with no values. Read the component and version columns in its tab-separated stdout. It reports R 4.6.0, Bioconductor 3.23, DADA2 1.40.0 and nine other R package versions. The helper has no option parser. Even an extra --help prints the same table.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/runtime/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Diagnostics are available in captured stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/runtime/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "id": "#project",
      "class": "CommandLineTool",
      "label": "Run a DADA2 project script",
      "doc": "Select an R source file that calls DADA2. Use the explicit Rscript route. A bare program name in the first position selects a container executable. Project code chooses filtering, error learning, inference, merging, chimera removal, reference data and output paths. For example, filterAndTrim returns input and retained counts, mergePairs needs corresponding forward and reverse inference and dereplication objects, and makeSequenceTable builds a sample-by-sequence matrix. The number of sequence columns in a nonchimera table counts distinct retained sequences. Sum a sample row for its represented reads, then compare with the filtered read count in the original tracking table. A taxonomy row annotates one sequence and its assigned ranks depend on the reference. assignTaxonomy, assignSpecies and addSpecies require suitable references supplied by the project. Use the exported derepFastq for FASTQ dereplication. The README also mentions the internal function derepFasta. Only tiny teaching data are packaged. Consult the matching R package help from the console for the functions used by your script.",
      "baseCommand": [
        "taf-dada2",
        "Rscript"
      ],
      "inputs": [
        {
          "id": "program",
          "label": "DADA2 project script",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Run an R source file inside the packaged DADA2 environment. Put project-specific API calls in this file.\nValue: One readable R source File, passed as the program token after Rscript.\nIf omitted: This named-file form requires a program. Use the finite-input, expression or interactive task for a different input source.\nConditions: The file must be available inside the container. Set paths, thresholds and output names in the script or pass the values it documents.\nExample: Use version.R to print the installed DADA2 version, or filter.R with the example FASTQ files."
        },
        {
          "id": "files",
          "label": "Input files passed to the script",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Stage the data files and pass their paths as the first trailing arguments in the order expected by the script.\nValue: An ordered array of readable Files. The filter.R example accepts one forward FASTQ or a forward/reverse pair, and table.R reads one tab-separated count file.\nIf omitted: The form stages no data files. A self-contained program such as version.R can run. Other scripts may require data.\nConditions: The array precedes the text arguments. A paired project needs synchronized mates for the same sample and matching record order. Other scripts may need separate externally supplied references.\nExample: Use pond-R1.fastq followed by pond-R2.fastq for paired filtering."
        },
        {
          "id": "arguments",
          "label": "Trailing project arguments",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Pass text values to commandArgs(trailingOnly=TRUE) in the project program. The script defines their meanings.\nValue: An ordered array of strings. One item containing spaces stays one argument. Empty strings and repeated values can be meaningful.\nIf omitted: The form appends no text arguments. A script that requires an output name may then stop.\nConditions: Values follow the program and any staged input files. A text value naming a file does not stage that file. Use a script file for multiline R code.\nExample: Use two words and 0 as two items to inspect their order, or qc as the single output-directory argument of the filtering example."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read values the program explicitly prints. A successful file-writing example can leave stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Tab-separated tables",
          "doc": "Collect tables in the job root and one directory below. Interpret columns using the project script.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv"
            ]
          }
        },
        {
          "id": "filtered_reads",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Filtered FASTQ files",
          "doc": "Collect gzipped FASTQ files written in the job root or one directory below.",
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
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read values the program explicitly prints. A successful file-writing example can leave stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The project defines its own inputs, options and output names. This form stages an ordered group of files followed by text arguments. Projects needing interleaved staged files and flags, directories, or additional interpreter options can use their own launch command. A string path must already be accessible to R. The fixed word encoder excludes multiline and certain shell-control characters."
        ],
        "missingOutputs": [
          "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program."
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
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/version/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/args/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/single/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/paired/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/table/result.json"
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
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "run-file",
            "label": "Run a self-contained project",
            "doc": "Select a script. The minimal program prints DADA2 and the installed version, separated by a tab. Read stdout. Other project scripts may also create files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "program"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a script. The minimal program prints DADA2 and the installed version, separated by a tab. Read stdout. Other project scripts may also create files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "version.R"
                    }
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/version.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/version/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "pass-values",
            "label": "Pass ordered values to project code",
            "doc": "The example reports each trailing argument's position, byte count and text. It receives four arguments, including an empty string and a value beginning with a dash.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The example reports each trailing argument's position, byte count and text. It receives four arguments, including an empty string and a value beginning with a dash.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "arguments.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "two words",
                      "",
                      "quote's",
                      "--stamp"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pass-values",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "arguments"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "arguments"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs required by this use of the DADA2 environment. The script determines its own argument contract.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/arguments.R",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/args/stdout",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/arguments.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/args/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "single",
            "label": "Filter one FASTQ file",
            "doc": "Use filter.R with the four-record artificial forward FASTQ and a new qc directory. The fixture excludes reads containing ambiguous bases. In qc/track.tsv, reads.in is 4 and reads.out is 3. The three retained records are in qc/forward.fastq.gz. These positions and filenames belong to the example script. Other projects can use their own conventions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use filter.R with the four-record artificial forward FASTQ and a new qc directory. The fixture excludes reads containing ambiguous bases. In qc/track.tsv, reads.in is 4 and reads.out is 3. The three retained records are in qc/forward.fastq.gz. These positions and filenames belong to the example script. Other projects can use their own conventions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "pond-R1.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "qc"
                    ]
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
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "contains",
                        "ref": {
                          "input": "arguments"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required by this use of the DADA2 environment. The script determines its own argument contract.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/filter.R",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R1.fastq",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/single/result.json",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/filter.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R1.fastq",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/single/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "paired",
            "label": "Filter synchronized forward and reverse FASTQ",
            "doc": "Use filter.R with matching forward/reverse files and a fresh paired_qc directory. The tracked unit is a read pair. Of four input pairs, two pass both mate filters. Check the two retained IDs in each filtered FASTQ and read the pair counts in paired_qc/track.tsv. These positions and filenames belong to the example script. Other projects can use their own conventions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use filter.R with matching forward/reverse files and a fresh paired_qc directory. The tracked unit is a read pair. Of four input pairs, two pass both mate filters. Check the two retained IDs in each filtered FASTQ and read the pair counts in paired_qc/track.tsv. These positions and filenames belong to the example script. Other projects can use their own conventions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "filter.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "pond-R1.fastq"
                      },
                      {
                        "class": "File",
                        "location": "pond-R2.fastq"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "paired_qc"
                    ]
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 2,
                          "max": 2
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "contains",
                        "ref": {
                          "input": "arguments"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required by this use of the DADA2 environment. The script determines its own argument contract.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/filter.R",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R1.fastq",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R2.fastq",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/paired/result.json",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/filter.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R1.fastq",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-R2.fastq",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/paired/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "table",
            "label": "Build a sample-by-sequence count table",
            "doc": "Use table.R with the sample, sequence and count columns in pond-counts.tsv and choose a new output name asv.tsv. makeSequenceTable returns a sample-by-sequence matrix. The output has two sample rows, three distinct sequence columns and row totals of seven and four. These values count the example's supplied abundances. These positions and filenames belong to the example script. Other projects can use their own conventions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "program"
              },
              {
                "input": "files"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use table.R with the sample, sequence and count columns in pond-counts.tsv and choose a new output name asv.tsv. makeSequenceTable returns a sample-by-sequence matrix. The output has two sample rows, three distinct sequence columns and row totals of seven and four. These values count the example's supplied abundances. These positions and filenames belong to the example script. Other projects can use their own conventions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": {
                      "class": "File",
                      "location": "table.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "pond-counts.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "asv.tsv"
                    ]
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
                          "op": "defined",
                          "ref": {
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "arguments"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "arguments"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "contains",
                        "ref": {
                          "input": "arguments"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs required by this use of the DADA2 environment. The script determines its own argument contract.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/table.R",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-counts.tsv",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/table/result.json",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/table.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/pond-counts.tsv",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/table/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read values the program explicitly prints. A successful file-writing example can leave stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "files",
            "label": "Files written by the program",
            "doc": "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "id": "#stdin-program",
      "class": "CommandLineTool",
      "label": "Read a finite DADA2 program from stdin",
      "doc": "Choose this entry when the R program arrives on stdin. At a terminal pipe trusted R source to taf-dada2 Rscript -. In CWL supply that source file to the stream_file port. The dash selects the native program stream and the file is fed as bytes.",
      "baseCommand": [
        "taf-dada2",
        "Rscript",
        "-"
      ],
      "inputs": [
        {
          "id": "stream_file",
          "label": "R source to send on stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Supply the finite contents to feed to Rscript through standard input.\nValue: A readable File of R source used by the CWL stdin redirection.\nIf omitted: This CWL adapter requires the source File. A terminal can instead feed its own pipe. An empty stream produces no output in the tested case.\nConditions: The file holds the program, not sample data. The program consumes its own stdin, so supply analysis files separately when needed.\nExample: Use version.R as the finite source and read DADA2 followed by 1.40.0 in stdout."
        },
        {
          "id": "arguments",
          "label": "Trailing project arguments",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Pass text values to commandArgs(trailingOnly=TRUE) in the project program. The script defines their meanings.\nValue: An ordered array of strings. One item containing spaces stays one argument. Empty strings and repeated values can be meaningful.\nIf omitted: The form appends no text arguments. A script that requires an output name may then stop.\nConditions: Values follow the program and any staged input files. A text value naming a file does not stage that file. Use a script file for multiline R code.\nExample: Use two words and 0 as two items to inspect their order, or qc as the single output-directory argument of the filtering example."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read values printed by the finite R program. In the version example stdout contains the DADA2 version line.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Tab-separated tables",
          "doc": "Collect tables in the job root and one directory below. Interpret columns using the project script.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv"
            ]
          }
        },
        {
          "id": "filtered_reads",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Filtered FASTQ files",
          "doc": "Collect gzipped FASTQ files written in the job root or one directory below.",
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
          "doc": "Finite R source bytes read by the Rscript dash selector."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read values printed by the finite R program. In the version example stdout contains the DADA2 version line."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This stream adapter stages the source File and passes optional text arguments. Paths to extra data must already be visible inside the runtime. For explicit CWL staging of data files, use the named project form. Additional R interpreter options are outside this form."
        ],
        "missingOutputs": [
          "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program."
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
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream-args/result.json"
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
                "input": "stream_file"
              },
              {
                "input": "arguments"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "feed",
            "label": "Read and execute a finite program",
            "doc": "Supply version.R through stdin, followed by EOF. Read DADA2 and 1.40.0 on stdout. In a terminal the same task accepts a pipe.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply finite R source on stdin. The required CWL File is redirected by the runner."
            },
            "inputs": [
              {
                "input": "stream_file"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "stream_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply version.R through stdin, followed by EOF. Read DADA2 and 1.40.0 on stdout. In a terminal the same task accepts a pipe.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "version.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "version.R"
                    }
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/version.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "feed-values",
            "label": "Pass arguments to a streamed program",
            "doc": "Feed arguments.R on stdin and pass strings after the Rscript dash. The example reports two arguments in order, two words and 0.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply finite R source on stdin. The required CWL File is redirected by the runner."
            },
            "inputs": [
              {
                "input": "stream_file"
              },
              {
                "input": "arguments"
              }
            ],
            "common": [
              {
                "input": "stream_file"
              },
              {
                "input": "arguments"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Feed arguments.R on stdin and pass strings after the Rscript dash. The example reports two arguments in order, two words and 0.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "arguments.R"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "arguments.R"
                    }
                  },
                  {
                    "ref": {
                      "input": "arguments"
                    },
                    "value": [
                      "two words",
                      "0"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-feed-values",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "arguments"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "arguments"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs required by this use of the DADA2 environment. The script determines its own argument contract.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream-args/stdout",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/arguments.R",
                  "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream-args/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/arguments.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read values printed by the finite R program. In the version example stdout contains the DADA2 version line.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/version.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/version.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "files",
            "label": "Files written by the program",
            "doc": "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/stream/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/fixtures/version.R",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_file.path)",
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
      "id": "#expression",
      "class": "CommandLineTool",
      "label": "Query DADA2 with a short R expression",
      "doc": "Evaluate one short project expression, such as a version check. Use a named script for multiline source, multiple expressions or shell-sensitive text.",
      "baseCommand": [
        "taf-dada2",
        "Rscript"
      ],
      "inputs": [
        {
          "id": "expression",
          "label": "DADA2 query expression",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Evaluate one R expression with access to the installed DADA2 package.\nValue: A single nonempty string bound to Rscript -e.\nIf omitted: The expression form needs one value. The runtime inventory query can report package versions without any R code.\nConditions: Use this form for a short trusted query. The fixed encoder cannot carry multiline text or shell-control characters such as the less-than sign. Use a project file for assignment with a left arrow.\nExample: Use cat(as.character(utils::packageVersion(\"dada2\"))) to print 1.40.0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The example writes the installed DADA2 version without a trailing newline. Other expressions determine what is printed.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Tab-separated tables",
          "doc": "Collect tables in the job root and one directory below. Interpret columns using the project script.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv"
            ]
          }
        },
        {
          "id": "filtered_reads",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Filtered FASTQ files",
          "doc": "Collect gzipped FASTQ files written in the job root or one directory below.",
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
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The example writes the installed DADA2 version without a trailing newline. Other expressions determine what is printed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This form accepts one expression. Use the named program form for a complete DADA2 project."
        ],
        "missingOutputs": [
          "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program."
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
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/result.json"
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
                "input": "expression"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "expression"
              },
              "value": ""
            },
            "doc": "Rscript -e needs a nonempty expression.",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/Rscript-help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "query",
            "label": "Read one value from DADA2",
            "doc": "Use the version expression without external input files. Read 1.40.0 from stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "expression"
              }
            ],
            "common": [
              {
                "input": "expression"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the version expression without external input files. Read 1.40.0 from stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "expression"
                    },
                    "value": "cat(as.character(utils::packageVersion(\"dada2\")))"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/Rscript-help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The example writes the installed DADA2 version without a trailing newline. Other expressions determine what is printed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/Rscript-help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/Rscript-help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "files",
            "label": "Files written by the program",
            "doc": "Scripts choose their outputs. The CWL form collects lowercase .tsv and .fastq.gz files in the job directory and its immediate subdirectories. Retrieve deeper outputs, .rds objects, plots and other names from the path selected in the program.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/expression/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/image-02/Rscript-help/stdout",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "id": "#console",
      "class": "CommandLineTool",
      "label": "Open an interactive DADA2 session",
      "doc": "Use an attached terminal to inspect the installed package, try project statements or read help such as help(\"makeSequenceTable\", package=\"dada2\"). The tagged wrapper passes Docker -i. On this release an empty pipe printed a banner and exited successfully. Finite piped commands reported interactive() and isatty(stdin()) both FALSE. For a live Docker console use an attached terminal and request -t in TAFFISH_DOCKER_RUN_ARGS. At the R prompt use q(save=\"no\") to exit without saving the workspace.",
      "baseCommand": [
        "taf-dada2",
        "R"
      ],
      "inputs": [
        {
          "id": "clean",
          "label": "Start a clean DADA2 console",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--vanilla"
          },
          "doc": "Purpose: Start R with --vanilla for a session that skips saved workspace restoration and user/site startup files.\nValue: A switch with no following value.\nIf omitted: R applies its ordinary startup and workspace rules, which depend on the operator's environment.\nConditions: An interactive prompt needs a terminal. This switch alone does not allocate one. A closed noninteractive stdin can let clean R exit at once.\nExample: Enable --vanilla and query utils::packageVersion(\"dada2\") in the fresh console.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vanilla"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The terminal shows R prompts and values until you quit. A recorded transcript includes echoed input and prompts.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Terminal input from the operator until R exits. Plain batch capture does not allocate a terminal."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The terminal shows R prompts and values until you quit. A recorded transcript includes echoed input and prompts."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "R is the host of this DADA2 session. The general R command-line option set and interactive graphics devices are outside this form."
        ],
        "missingOutputs": [
          "The live terminal and user-created files depend on the session. The CWL capture collects stdout and stderr after exit. Preserve other work at the location chosen in R."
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
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Observed this exact host query or fixed arm64 release example. Compare the associated command, standard output and resulting files."
          ],
          "evidence": "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty-clean/result.json"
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
                "input": "clean"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "open",
            "label": "Inspect DADA2 at the R prompt",
            "doc": "Attach a terminal, start R, inspect the installed package and quit. The clean example disables workspace restore and save. A plain CWL subprocess needs an external terminal adapter to run this interaction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "An attached R terminal. At the prompt query utils::packageVersion(\"dada2\") and leave with q(save=\"no\")."
            },
            "inputs": [
              {
                "input": "clean"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Attach a terminal, start R, inspect the installed package and quit. The clean example disables workspace restore and save. A plain CWL subprocess needs an external terminal adapter to run this interaction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "An attached R terminal. At the prompt query utils::packageVersion(\"dada2\") and leave with q(save=\"no\")."
                  }
                },
                "values": []
              },
              {
                "key": "clean-start",
                "doc": "Use a clean R session for the same DADA2 lookup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "An attached R terminal. At the prompt query utils::packageVersion(\"dada2\") and leave with q(save=\"no\")."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "clean"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "live"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty-clean/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The terminal shows R prompts and values until you quit. A recorded transcript includes echoed input and prompts.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty-clean/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read captured stderr for interpreter diagnostics, DADA2 messages and errors. A script can also write progress to stdout. Check the exit status and the expected data files before using a result.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty-clean/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "live",
            "label": "Interactive prompt",
            "doc": "Read the package version and help at the live R prompt. Save project files explicitly when you need to retain them.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/native-02/tty-clean/result.json",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/dada2/1.40.0-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr"
    }
  ]
}
