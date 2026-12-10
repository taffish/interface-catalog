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
  "taffish:entryBasis": "The tagged taf-braker3 launcher publicly exposes the BRAKER annotation driver and wrapper queries. The fixed BRAKER script directory supplies fifteen additional source-identified utility commands, each with its own parser, usage or stream contract. The two annotation forms use the same braker.pl program. Tools from other projects available in command mode are outside this App's entry count. Per-process coverage and prerequisites apply to the described tasks.",
  "taffish:app": {
    "repository": "https://github.com/taffish/braker3",
    "name": "braker3",
    "version": "3.0.8-r1",
    "command": "taf-braker3"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Braker3 task",
      "doc": "Read the Braker3 launcher help. Choose the package version or compile entry to inspect the launcher. Choose braker for annotation or the pattern-list form for explicit repeated splice patterns. Choose Compare exact annotation intervals for two- or three-set comparison, ETP hints for an existing evidence run, or the named BRAKER utility for file conversion, training-set maintenance or annotation summaries. See the selected utility for output locations and in-place writes.",
      "baseCommand": [
        "taf-braker3",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Capture the requested package text in capture.stdout.",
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
          "doc": "Capture the requested package text in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/independent-source/package-scope-01.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#braker",
            "#braker-pattern-list",
            "#cleanup",
            "#compare-intervals",
            "#accuracy-table",
            "#downsample-training",
            "#ensure-training-size",
            "#filter-genemark",
            "#strand-introns",
            "#filter-augustus",
            "#genes-in-introns",
            "#protein-mapping-stdin",
            "#etp-hints",
            "#gc-content",
            "#classify-protein-hints",
            "#sort-genemark",
            "#add-utrs"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Choose a Braker3 task",
            "doc": "No data input. Use an empty object; leave stdin unused.",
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
                "doc": "No data input. Use an empty object; leave stdin unused.",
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
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Capture the requested package text in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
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
      "label": "Read the package version",
      "doc": "Read the Braker3 TAFFISH package version and repository from stdout. For the BRAKER program version, choose the version usage under braker.",
      "baseCommand": [
        "taf-braker3",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Capture the requested package text in capture.stdout.",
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
          "doc": "Capture the requested package text in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/independent-source/package-scope-01.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Read the package version",
            "doc": "No data input. Use an empty object; leave stdin unused.",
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
                "doc": "No data input. Use an empty object; leave stdin unused.",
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
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Capture the requested package text in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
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
      "label": "Inspect the compiled default launcher",
      "doc": "Print the compiled default launcher to stdout to inspect how it would start braker.pl.",
      "baseCommand": [
        "taf-braker3",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Capture the requested package text in capture.stdout.",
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
          "doc": "Capture the requested package text in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/independent-source/host-compile-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "query",
            "label": "Inspect the compiled default launcher",
            "doc": "No data input. Use an empty object; leave stdin unused.",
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
                "doc": "No data input. Use an empty object; leave stdin unused.",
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
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Capture the requested package text in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/package/docs/help.md"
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
      "id": "#braker",
      "class": "CommandLineTool",
      "label": "Annotate a eukaryotic genome",
      "doc": "The published taf-braker3 wrapper dispatches this explicit braker.pl command inside the fixed linux/amd64 container. Choose genome-only ES, RNA-supported ET, protein-supported EP, combined ETP, or a documented resume path. Inputs refer to a single consistent assembly. Hints content, not just filenames, determines evidence modes. Prepare scientifically appropriate input data and a private writable AUGUSTUS configuration. Text paths outside the image need suitable runtime mounts; image-owned /opt and /usr tool paths do not need host mounts. CWL File inputs require both staging and source locations to be accessible inside the wrapper container. The pipeline interpolates downstream shell text: use simple paths and identifiers without whitespace, commas or shell metacharacters. These are complete illustrative calls with separately described resource prerequisites, not claims of full pipeline execution. Query/parser, isolated source expressions and three real checkSoftware early-exit controls have run in the pinned amd64 image; training and gene prediction have not.",
      "baseCommand": [
        "taf-braker3",
        "braker.pl"
      ],
      "inputs": [
        {
          "id": "alternatives_from_evidence",
          "label": "Evidence-supported alternative transcripts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--alternatives-from-evidence",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Control whether AUGUSTUS reports transcript alternatives supported by hints.\nValue: The literal string true or false, not a command-line switch.\nIf omitted: Use true.\nConditions: The value is checked case-sensitively; this does not request every possible transcript alternative. Forwarded to the hinted AUGUSTUS prediction commands; not consumed by the ab initio commands in ES.\nExample: Use \"true\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--alternatives-from-evidence"
          }
        },
        {
          "id": "AUGUSTUS_CONFIG_PATH",
          "label": "AUGUSTUS configuration",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--AUGUSTUS_CONFIG_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing the complete AUGUSTUS configuration tree.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Use a private writable copy of the complete AUGUSTUS config tree; species/ must be writable. Training can change parameters. A read-only tree can trigger copying to runtime HOME/.augustus and chmod of its species directory.\nExample: Use \"/data/augustus-config\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_CONFIG_PATH"
          }
        },
        {
          "id": "AUGUSTUS_BIN_PATH",
          "label": "AUGUSTUS binaries",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--AUGUSTUS_BIN_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing augustus and etraining.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The image defines this environment variable; otherwise config-relative and system locations are considered.\nExample: Use \"/opt/Augustus/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_BIN_PATH"
          }
        },
        {
          "id": "AUGUSTUS_SCRIPTS_PATH",
          "label": "AUGUSTUS scripts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--AUGUSTUS_SCRIPTS_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing the matching AUGUSTUS helper scripts.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The image defines this environment variable; otherwise config-relative and system locations are considered.\nExample: Use \"/opt/Augustus/scripts\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_SCRIPTS_PATH"
          }
        },
        {
          "id": "DIAMOND_PATH",
          "label": "DIAMOND binary",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--DIAMOND_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing diamond.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Preferred over BLAST when found. An explicit BLAST_PATH without DIAMOND_PATH bypasses this initial search.\nExample: Use \"/opt/ETP/tools\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--DIAMOND_PATH"
          }
        },
        {
          "id": "BLAST_PATH",
          "label": "BLAST+ binaries",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--BLAST_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing blastp and makeblastdb.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The actual source requires BLAST+, despite old help text naming blastall/formatdb. The example requires externally prepared compatible tools.\nExample: Use \"/data/tools/blast/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BLAST_PATH"
          }
        },
        {
          "id": "PYTHON3_PATH",
          "label": "Python interpreter directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--PYTHON3_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing python3.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. This is the image default interpreter directory. The chosen interpreter needs the required modules. skipGetAnnoFromFasta does not remove every Python invocation.\nExample: Use \"/opt/conda/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--PYTHON3_PATH"
          }
        },
        {
          "id": "JAVA_PATH",
          "label": "Java interpreter directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--JAVA_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing java.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The UTR version check calls java from PATH and requires 1.8; setting only this directory cannot correct an incompatible PATH. The example requires prepared Java 8. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"/data/tools/java8/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--JAVA_PATH"
          }
        },
        {
          "id": "GUSHR_PATH",
          "label": "GUSHR script directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--GUSHR_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing gushr.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The example requires an externally prepared compatible GUSHR installation. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"/data/tools/gushr\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GUSHR_PATH"
          }
        },
        {
          "id": "CDBTOOLS_PATH",
          "label": "Sequence index utilities",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 19,
            "prefix": "--CDBTOOLS_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing cdbfasta and cdbyank.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Required for repairing predictions with in-frame stop codons unless that step is skipped.\nExample: Use \"/opt/cdbfasta\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--CDBTOOLS_PATH"
          }
        },
        {
          "id": "MAKEHUB_PATH",
          "label": "MakeHub directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--MAKEHUB_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing make_hub.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Relevant only when makehub is enabled; unavailable MakeHub does not imply other prediction modes are unavailable. This fixed directory lacks bigGenePred.as and cytoBand.as. For offline use, prepare both schema files in the dedicated run directory under tmp-hub_<actual-species>/ before MakeHub starts; see makehub.\nExample: Use \"/opt/MakeHub\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--MAKEHUB_PATH"
          }
        },
        {
          "id": "bam",
          "label": "RNA alignment files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate intron evidence from RNA-seq alignments and supply alignments to GeneMark-ETP.\nValue: Existing BAM paths. One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Use another RNA evidence source, or select a mode without RNA evidence.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. For ETP, spliced alignments need XS strand tags (for example HISAT2 --dta). When stranded is set, its item order and count must match this list.\nExample: Use \"/data/rna1.bam,/data/rna2.bam\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam"
          }
        },
        {
          "id": "BAMTOOLS_PATH",
          "label": "BamTools binary",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--BAMTOOLS_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing bamtools.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Used when preparing and inspecting BAM evidence.\nExample: Use \"/usr/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BAMTOOLS_PATH"
          }
        },
        {
          "id": "SRATOOLS_PATH",
          "label": "SRA Toolkit binaries",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 23,
            "prefix": "--SRATOOLS_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing fastq-dump and prefetch.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The fixed image bundles both tools here. They are needed for RNA IDs not found locally; no retrieval was tested.\nExample: Use \"/opt/ETP/tools\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SRATOOLS_PATH"
          }
        },
        {
          "id": "HISAT2_PATH",
          "label": "HISAT2 binaries",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--HISAT2_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing hisat2 and hisat2-build.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The setup verifies this directory, but the later alignment/build commands use bare names from PATH. Keep PATH consistent; an alternate directory alone does not select a different runtime.\nExample: Use \"/opt/ETP/tools\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--HISAT2_PATH"
          }
        },
        {
          "id": "threads",
          "label": "Requested computation threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the upstream concurrency request for prediction and training programs.\nValue: An integer worker request, not a hard per-stage CPU limit.\nIf omitted: Use 1.\nConditions: AUGUSTUS prediction is affected by contig count. Optimization selects at least 8 cross-validation folds when parallelism is requested and can choose more based on training-set size: a request of 2 can pass --cpus=8. The source warns above 48 and when exceeding visible CPUs; it does not guarantee a strict resource cap.\nExample: Use 2 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "fungus",
          "label": "Fungal branch-point model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--fungus"
          },
          "doc": "Purpose: Ask GeneMark to use its fungal branch-point model.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Use the ordinary GeneMark model.\nConditions: Choose this only for an appropriate genome; enabling it does not infer that the organism is fungal. This override is forwarded only in legacy ES/ET/EP paths; the fresh ETP invocation does not consume it.\nExample: Enable --fungus.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fungus"
          }
        },
        {
          "id": "neg_fungus",
          "label": "Explicit negative Fungal branch-point model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 126,
            "prefix": "--nofungus"
          },
          "doc": "Purpose: Reset the parsed state for --fungus to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nofungus; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nofungus only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nofungus"
          }
        },
        {
          "id": "extrinsicCfgFiles",
          "label": "Extrinsic evidence configurations",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--extrinsicCfgFiles",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace the mode-specific AUGUSTUS evidence weighting configuration.\nValue: Existing configuration paths in native list order. One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Choose bundled rnaseq/ep/etp configuration variants according to mode.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The source accepts at most two paths with UTR off or four with UTR on, but paths three and four are assigned and not consumed. Actual prediction selects file one or two according to the local UTR state. Do not infer that all four accepted files affect output. Source labels must cover the hints.\nExample: Use \"/data/config/rnaseq.cfg\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extrinsicCfgFiles"
          }
        },
        {
          "id": "GENEMARK_PATH",
          "label": "GeneMark tool tree",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--GENEMARK_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing gmetp.pl plus gmst/, gmes/ and GeneMarkSTFiltering/ in ETP mode; gmes_petap.pl for ES/ET/EP.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The image sets /opt/ETP/bin. Legacy modes also consider its gmes/ child; mode-specific required files differ.\nExample: Use \"/opt/ETP/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GENEMARK_PATH"
          }
        },
        {
          "id": "PROTHINT_PATH",
          "label": "ProtHint scripts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--PROTHINT_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing prothint.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The full pipeline checks for ProtHint 2.6.0 in relevant modes.\nExample: Use \"/opt/ETP/bin/gmes/ProtHint/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--PROTHINT_PATH"
          }
        },
        {
          "id": "TSEBRA_PATH",
          "label": "TSEBRA scripts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--TSEBRA_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing tsebra.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The setup requires this executable even outside ETP; it is later used for the ETP merge and optional BUSCO-driven selection.\nExample: Use \"/opt/TSEBRA/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--TSEBRA_PATH"
          }
        },
        {
          "id": "AUGUSTUS_hints_preds",
          "label": "Existing AUGUSTUS predictions for UTR work",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 31,
            "prefix": "--AUGUSTUS_hints_preds",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use existing hints-based predictions as the starting point for UTR-only work.\nValue: An augustus.hints.gtf from the same assembly and species parameters.\nIf omitted: Run the usual AUGUSTUS training/prediction path.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. Requires BAM evidence; the intended use supplies no separate hints file. The source exclusion check uses a not-yet-set hintsfile scalar, so it does not reliably reject a supplied hints list. It skips GeneMark and optimization and activates UTR unless addUTR=on. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"augustus.hints.gtf\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_hints_preds"
          }
        },
        {
          "id": "genome",
          "label": "Genome assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 32,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the genomic sequence on which all predictions and evidence coordinates are based.\nValue: One repeat-softmasked DNA FASTA file with short unique sequence identifiers.\nIf omitted: Required for analysis; help, version and the limited checkSoftware path do not require it.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. BAM headers, hints and reused predictions must refer to this assembly.\nExample: Use \"genome.fa\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome"
          }
        },
        {
          "id": "gff3",
          "label": "Additional GFF3 results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--gff3"
          },
          "doc": "Purpose: Convert the final gene set to an additional GFF3 representation.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Retain the normal GTF representation.\nConditions: GFF3 is an additional product; it does not change the expected format of supplied GTF files.\nExample: Enable --gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gff3"
          }
        },
        {
          "id": "hints",
          "label": "Existing extrinsic evidence",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--hints",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Reuse AUGUSTUS-style evidence rather than generating every hint from raw alignments.\nValue: Existing nine-column GFF hints files with no directive, comment or blank lines; the native validator requires nine fields on every line. One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Generate hints from supplied RNA/protein data, or use genome-only mode.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The src=E/P attributes affect mode selection. Use ProtHint prothint_augustus.gff for protein hints. Fresh GeneMark-ETP does not use hints in place of BAM plus proteins. Protein hints cannot accompany prot_seq in EP/ETP. When ETP is skipped, do not combine an explicit hints list with gmetp_results_dir.\nExample: Use \"/data/rna-hints.gff\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hints"
          }
        },
        {
          "id": "optCfgFile",
          "label": "Expert AUGUSTUS configuration",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--optCfgFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Forward an additional configuration file to the AUGUSTUS calls that use it.\nValue: An existing AUGUSTUS configuration file.\nIf omitted: Use the selected species and mode configurations.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. Native help labels the proposed PPX use as unimplemented. This field does not promise that supplying a profile enables PPX throughout BRAKER. Forwarded only by the hinted AUGUSTUS command paths in this source, not the ES ab initio commands.\nExample: Use \"expert.cfg\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--optCfgFile"
          }
        },
        {
          "id": "overwrite",
          "label": "Permit selected cached-file replacement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--overwrite"
          },
          "doc": "Purpose: Ask applicable stages to overwrite existing intermediate results.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Use ordinary native freshness/reuse decisions.\nConditions: The help warns that this is incompletely implemented. It does not uniformly overwrite every artifact or override species parameter protections.\nExample: Enable --overwrite.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overwrite"
          }
        },
        {
          "id": "neg_overwrite",
          "label": "Explicit negative Permit selected cached-file replacement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 136,
            "prefix": "--nooverwrite"
          },
          "doc": "Purpose: Reset the parsed state for --overwrite to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nooverwrite; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nooverwrite only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nooverwrite"
          }
        },
        {
          "id": "SAMTOOLS_PATH",
          "label": "Samtools binary",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 37,
            "prefix": "--SAMTOOLS_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing samtools.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Required for ETP. Some non-ETP setup paths tolerate absence, but the raw-read alignment branch still calls samtools sort. Default PATH selects /usr/bin/samtools, not the ETP copy.\nExample: Use \"/usr/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SAMTOOLS_PATH"
          }
        },
        {
          "id": "COMPLEASM_PATH",
          "label": "Compleasm scripts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--COMPLEASM_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing compleasm.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Used when busco_lineage is supplied; matching lineage data are a separate requirement.\nExample: Use \"/opt/compleasm_kit\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--COMPLEASM_PATH"
          }
        },
        {
          "id": "busco_lineage",
          "label": "BUSCO lineage for guided selection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--busco_lineage",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate compleasm hints and use completeness comparisons to choose TSEBRA results.\nValue: A lineage identifier understood by the bundled compleasm release, such as the documented odb10 lineage.\nIf omitted: Do not add BUSCO-guided hints or run this completeness-driven selection.\nConditions: Matching lineage resources and compleasm dependencies must be available. Native helpers may fetch resources; offline use requires a fully prepared compatible cache. This changes the prediction procedure, so it is not an independent unbiased BUSCO assessment.\nExample: Use \"embryophyta_odb10\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--busco_lineage"
          }
        },
        {
          "id": "skipGeneMark_ES",
          "label": "Reuse GeneMark-ES results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--skipGeneMark-ES"
          },
          "doc": "Purpose: Skip generating the GeneMark-ES predictions for a resume run.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run GeneMark-ES when selected, unless another reuse condition sets the skip state.\nConditions: Provide geneMarkGtf or the expected compatible cached result. This does not generate missing predictions.\nExample: Enable --skipGeneMark-ES.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGeneMark-ES"
          }
        },
        {
          "id": "neg_skipGeneMark_ES",
          "label": "Explicit negative Reuse GeneMark-ES results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "--noskipGeneMark-ES"
          },
          "doc": "Purpose: Reset the parsed state for --skipGeneMark-ES to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipGeneMark-ES; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipGeneMark-ES only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipGeneMark-ES"
          }
        },
        {
          "id": "skipGeneMark_ET",
          "label": "Reuse GeneMark-ET results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--skipGeneMark-ET"
          },
          "doc": "Purpose: Skip generating the GeneMark-ET predictions for a resume run.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run GeneMark-ET when selected, unless another reuse condition sets the skip state.\nConditions: Provide geneMarkGtf or the expected compatible cached result and retain the RNA evidence needed for subsequent steps.\nExample: Enable --skipGeneMark-ET.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGeneMark-ET"
          }
        },
        {
          "id": "neg_skipGeneMark_ET",
          "label": "Explicit negative Reuse GeneMark-ET results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 141,
            "prefix": "--noskipGeneMark-ET"
          },
          "doc": "Purpose: Reset the parsed state for --skipGeneMark-ET to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipGeneMark-ET; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipGeneMark-ET only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipGeneMark-ET"
          }
        },
        {
          "id": "skipGeneMark_EP",
          "label": "Reuse GeneMark-EP results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--skipGeneMark-EP"
          },
          "doc": "Purpose: Skip generating the GeneMark-EP predictions for a resume run.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run GeneMark-EP when selected, unless another reuse condition sets the skip state.\nConditions: Provide compatible GeneMark predictions and the protein hints/resources required by the later AUGUSTUS steps.\nExample: Enable --skipGeneMark-EP.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGeneMark-EP"
          }
        },
        {
          "id": "neg_skipGeneMark_EP",
          "label": "Explicit negative Reuse GeneMark-EP results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 142,
            "prefix": "--noskipGeneMark-EP"
          },
          "doc": "Purpose: Reset the parsed state for --skipGeneMark-EP to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipGeneMark-EP; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipGeneMark-EP only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipGeneMark-EP"
          }
        },
        {
          "id": "skipGeneMark_ETP",
          "label": "Reuse GeneMark-ETP results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--skipGeneMark-ETP"
          },
          "doc": "Purpose: Skip the GeneMark-ETP analysis step while continuing later steps.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run GeneMark-ETP when selected unless the supplied reuse inputs already activate skipping.\nConditions: Use an intact gmetp_results_dir or geneMarkGtf plus traingenes plus compatible mixed hints. The switch alone is not a replacement for those outputs. This state is also enabled by skipAllTraining, complete-directory reuse, or the three-file reuse combination. It rejects RNA IDs/directories, protein FASTA and hints together with gmetp_results_dir.\nExample: Enable --skipGeneMark-ETP.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGeneMark-ETP"
          }
        },
        {
          "id": "neg_skipGeneMark_ETP",
          "label": "Explicit negative Reuse GeneMark-ETP results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 143,
            "prefix": "--noskipGeneMark-ETP"
          },
          "doc": "Purpose: Reset the parsed state for --skipGeneMark-ETP to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipGeneMark-ETP; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipGeneMark-ETP only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipGeneMark-ETP"
          }
        },
        {
          "id": "skipOptimize",
          "label": "Skip species parameter optimization",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--skipOptimize"
          },
          "doc": "Purpose: Omit optimize_augustus.pl while retaining other applicable training and prediction steps.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Optimize the species parameters.\nConditions: The native help discourages skipping this. This is distinct from skipping all training.\nExample: Enable --skipOptimize.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipOptimize"
          }
        },
        {
          "id": "neg_skipOptimize",
          "label": "Explicit negative Skip species parameter optimization",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 144,
            "prefix": "--noskipOptimize"
          },
          "doc": "Purpose: Reset the parsed state for --skipOptimize to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipOptimize; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipOptimize only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipOptimize"
          }
        },
        {
          "id": "skipIterativePrediction",
          "label": "Skip second protein-supported prediction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--skipIterativePrediction"
          },
          "doc": "Purpose: Bypass the second iterative prediction branch in EP mode.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Allow that branch in the relevant mode.\nConditions: The implementation tests defined(state), not its truth value: even the explicit --noskipIterativePrediction spelling skips that branch. To retain iteration, omit both spellings.\nExample: Enable --skipIterativePrediction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipIterativePrediction"
          }
        },
        {
          "id": "neg_skipIterativePrediction",
          "label": "Explicit negative Skip second protein-supported prediction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 145,
            "prefix": "--noskipIterativePrediction"
          },
          "doc": "Purpose: This explicit negative spelling still skips the EP iterative branch because the source tests whether the variable is defined. Omit both spellings to retain iteration.\nValue: A separate native switch taking no value. True emits --noskipIterativePrediction; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipIterativePrediction only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipIterativePrediction"
          }
        },
        {
          "id": "skipAllTraining",
          "label": "Predict with existing species parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--skipAllTraining"
          },
          "doc": "Purpose: Skip GeneMark and AUGUSTUS training and use an already prepared parameter set.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run the mode-appropriate training.\nConditions: Automatically activates useexisting. Supply species and a complete matching config/species tree. Input hints may still be generated; this does not make the whole pipeline read-only. Its implied ETP skip rejects RNA IDs/directories, prot_seq and simultaneous hints plus gmetp_results_dir, regardless of the selected mode.\nExample: Enable --skipAllTraining.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipAllTraining"
          }
        },
        {
          "id": "neg_skipAllTraining",
          "label": "Explicit negative Predict with existing species parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 146,
            "prefix": "--noskipAllTraining"
          },
          "doc": "Purpose: Reset the parsed state for --skipAllTraining to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipAllTraining; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipAllTraining only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipAllTraining"
          }
        },
        {
          "id": "skipGetAnnoFromFasta",
          "label": "Skip selected sequence conversions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--skipGetAnnoFromFasta"
          },
          "doc": "Purpose: Skip the guarded AUGUSTUS annotation-to-FASTA conversions.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Generate the corresponding coding and protein FASTA outputs.\nConditions: Requires skip_fixing_broken_genes to be enabled as well. The final braker.gtf merge still invokes a sequence converter unconditionally in this source. The flag does not guarantee absence of FASTA results or remove every Python/Biopython requirement.\nExample: Enable --skipGetAnnoFromFasta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skipGetAnnoFromFasta"
          }
        },
        {
          "id": "neg_skipGetAnnoFromFasta",
          "label": "Explicit negative Skip selected sequence conversions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 147,
            "prefix": "--noskipGetAnnoFromFasta"
          },
          "doc": "Purpose: Reset the parsed state for --skipGetAnnoFromFasta to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskipGetAnnoFromFasta; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskipGetAnnoFromFasta only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskipGetAnnoFromFasta"
          }
        },
        {
          "id": "species",
          "label": "AUGUSTUS parameter-set name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the trained or reused AUGUSTUS species configuration.\nValue: A unique name in the selected config/species tree.\nIf omitted: Choose the first available Sp_<number> name.\nConditions: Whitespace is converted to underscores; a reserved word triggers a warning and substitution with an available Sp_<number>, rather than immediate rejection. Use a new simple name for training. Existing parameters require useexisting or skipAllTraining and may be overwritten if training still runs.\nExample: Use \"example_species\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--species"
          }
        },
        {
          "id": "softmasking_off",
          "label": "Disable repeat softmasking",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--softmasking_off"
          },
          "doc": "Purpose: Tell the relevant prediction paths not to honor lower-case repeat masking.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Use softmasking.\nConditions: The native help discourages disabling it. UTR=on requires softmasking and rejects this enabled switch.\nExample: Enable --softmasking_off.",
          "taffish:cli": {
            "origin": "local",
            "long": "--softmasking_off"
          }
        },
        {
          "id": "neg_softmasking_off",
          "label": "Explicit negative Disable repeat softmasking",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 149,
            "prefix": "--nosoftmasking_off"
          },
          "doc": "Purpose: Reset the parsed state for --softmasking_off to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nosoftmasking_off; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nosoftmasking_off only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nosoftmasking_off"
          }
        },
        {
          "id": "useexisting",
          "label": "Permit existing species parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--useexisting"
          },
          "doc": "Purpose: Allow reuse of a named existing AUGUSTUS parameter set.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Require a new parameter-set name when training.\nConditions: Training can overwrite those parameters. Use a private writable config copy; combine with skipAllTraining only when no retraining is intended.\nExample: Enable --useexisting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--useexisting"
          }
        },
        {
          "id": "neg_useexisting",
          "label": "Explicit negative Permit existing species parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "prefix": "--nouseexisting"
          },
          "doc": "Purpose: Reset the parsed state for --useexisting to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nouseexisting; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nouseexisting only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nouseexisting"
          }
        },
        {
          "id": "UTR",
          "label": "Train and predict UTRs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--UTR",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Enable RNA-coverage-based UTR training/prediction, or explicitly disable it.\nValue: The literal on or off.\nIf omitted: Use off, unless AUGUSTUS_hints_preds activates UTR training.\nConditions: on requires softmasking and BAM data and is exclusive with addUTR=on. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"off\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--UTR"
          }
        },
        {
          "id": "addUTR",
          "label": "Add UTRs to predictions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--addUTR",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request RNA-coverage-derived UTR addition.\nValue: The literal on or off.\nIf omitted: Use off.\nConditions: on needs BAM data and is exclusive with UTR=on. It can use predictions from the normal preceding pipeline or an external AUGUSTUS_hints_preds file. With an external file, also set skipAllTraining for an addition-only task: otherwise the source enters train_utr, can optimize parameters and can fail for insufficient training loci. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"off\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--addUTR"
          }
        },
        {
          "id": "workingdir",
          "label": "Dedicated analysis directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 53,
            "prefix": "--workingdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory that stores results, logs and intermediates.\nValue: A new or dedicated writable directory, with a writable existing parent.\nIf omitted: Create and use braker/ below the invocation directory.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. An explicit path is used directly, without another braker subdirectory. Ordinary empty files below the run root may be recursively deleted even with nocleanup. Do not use a shared data directory.\nExample: Use \"braker-run\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--workingdir"
          }
        },
        {
          "id": "filterOutShort",
          "label": "Filter suspicious short training genes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--filterOutShort"
          },
          "doc": "Purpose: Discard supported short training genes when a nearby supported intron suggests a truncated model.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Keep the usual candidate training genes.\nConditions: Uses RNA intron support and a neighboring-intron multiplicity threshold of 20 percent of the gene average. This is not a minimum length filter on all predictions. Only the non-ES supported-gene filtering branch consumes this flag. ES instead uses its separate CDS-length selection.\nExample: Enable --filterOutShort.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filterOutShort"
          }
        },
        {
          "id": "neg_filterOutShort",
          "label": "Explicit negative Filter suspicious short training genes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 154,
            "prefix": "--nofilterOutShort"
          },
          "doc": "Purpose: Reset the parsed state for --filterOutShort to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nofilterOutShort; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nofilterOutShort only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nofilterOutShort"
          }
        },
        {
          "id": "crf",
          "label": "Try conditional random field training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--crf"
          },
          "doc": "Purpose: Train AUGUSTUS CRF parameters and compare their accuracy with the HMM parameters.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Do not request CRF training.\nConditions: Without keepCrf, revert to HMM only when its native target score is strictly greater than the CRF score; ties retain CRF. Requires an actual training path.\nExample: Enable --crf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--crf"
          }
        },
        {
          "id": "neg_crf",
          "label": "Explicit negative Try conditional random field training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 155,
            "prefix": "--nocrf"
          },
          "doc": "Purpose: Reset the parsed state for --crf to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nocrf; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nocrf only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nocrf"
          }
        },
        {
          "id": "keepCrf",
          "label": "Retain CRF parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--keepCrf"
          },
          "doc": "Purpose: Keep CRF-trained parameters even when the native comparison does not show improvement.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Keep the usual accuracy-based decision.\nConditions: Meaningful when CRF training occurs; this does not independently request a training run.\nExample: Enable --keepCrf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keepCrf"
          }
        },
        {
          "id": "neg_keepCrf",
          "label": "Explicit negative Retain CRF parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 156,
            "prefix": "--nokeepCrf"
          },
          "doc": "Purpose: Reset the parsed state for --keepCrf to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nokeepCrf; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nokeepCrf only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nokeepCrf"
          }
        },
        {
          "id": "nice",
          "label": "Lower child process scheduling priority",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--nice"
          },
          "doc": "Purpose: Prefix the downstream system commands that support it with nice.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Use ordinary process scheduling.\nConditions: No numeric niceness argument is accepted by this flag. It does not reserve CPUs or memory.\nExample: Enable --nice.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nice"
          }
        },
        {
          "id": "neg_nice",
          "label": "Explicit negative Lower child process scheduling priority",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 157,
            "prefix": "--nonice"
          },
          "doc": "Purpose: Reset the parsed state for --nice to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nonice; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nonice only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nonice"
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
            "position": 58,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the complete native usage text and exit before mode detection or path setup.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Continue with another task; zero arguments also print usage.\nConditions: No data or writable analysis directory is needed. Parser errors are still reported before this early exit.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "neg_help",
          "label": "Explicit negative Read native help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 158,
            "prefix": "--nohelp"
          },
          "doc": "Purpose: Reset the parsed state for --help to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nohelp; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nohelp only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nohelp"
          }
        },
        {
          "id": "prot_seq",
          "label": "Protein evidence FASTA files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 59,
            "prefix": "--prot_seq",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate protein hints and provide the protein database used by the protein-supported prediction modes.\nValue: Existing protein FASTA paths. One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: No direct protein sequence evidence; protein hints or reused ETP results can determine the mode.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. A fresh ETP run needs real protein sequences as well as BAM alignments; mixed hints alone do not supply that database. EP/ETP rejects combining this with hints that contain src=P. Any explicit or implied skipGeneMark-ETP also rejects protein FASTA.\nExample: Use \"/data/proteins.fa\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prot_seq"
          }
        },
        {
          "id": "augustus_args",
          "label": "Additional AUGUSTUS command text",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--augustus_args",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append expert AUGUSTUS arguments to downstream prediction calls.\nValue: One string containing complete AUGUSTUS options separated by spaces.\nIf omitted: Append no extra arguments.\nConditions: The outer wrapper preserves one string, but braker.pl later inserts it into shell command text. Use reviewed literal options only; this is not an opaque argv list. Conflicts with BRAKER-managed options are not automatically resolved. Forwarded only by the hinted AUGUSTUS command paths in this source, not the ES ab initio commands.\nExample: Use \"--genemodel=complete\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--augustus_args"
          }
        },
        {
          "id": "rounds",
          "label": "AUGUSTUS optimization rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 61,
            "prefix": "--rounds"
          },
          "doc": "Purpose: Set the number of optimization cycles for species parameters.\nValue: A nonnegative integer round count forwarded to optimize_augustus.pl.\nIf omitted: Use 5.\nConditions: Ignored when optimization is skipped; zero is not a promise that training as a whole is disabled.\nExample: Use 5 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rounds"
          }
        },
        {
          "id": "geneMarkGtf",
          "label": "Reused GeneMark gene predictions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 62,
            "prefix": "--geneMarkGtf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Skip the matching GeneMark step by providing its existing gene predictions.\nValue: A GTF prediction file from the same assembly and compatible GeneMark run.\nIf omitted: Run GeneMark, unless a skip option or gmetp_results_dir selects an existing result.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. This sets the legacy skip flags. In ETP mode also supply hints and traingenes, or use the full gmetp_results_dir instead. Final gene/transcript IDs may be reassigned.\nExample: Use \"genemark.gtf\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--geneMarkGtf"
          }
        },
        {
          "id": "esmode",
          "label": "Genome-only self-training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 63,
            "prefix": "--esmode"
          },
          "doc": "Purpose: Select GeneMark-ES and AUGUSTUS ab initio annotation from a genome.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Infer ES, ET, EP or ETP from provided data and hints content.\nConditions: It overrides inference but rejects BAM, hints, prot_seq and gmetp_results_dir rather than silently ignoring those inputs. The final union braker.gtf is not necessarily preferable to the AUGUSTUS gene set.\nExample: Enable --esmode.",
          "taffish:cli": {
            "origin": "local",
            "long": "--esmode"
          }
        },
        {
          "id": "neg_esmode",
          "label": "Explicit negative Genome-only self-training",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 163,
            "prefix": "--noesmode"
          },
          "doc": "Purpose: Reset the parsed state for --esmode to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noesmode; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noesmode only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noesmode"
          }
        },
        {
          "id": "AUGUSTUS_ab_initio",
          "label": "Additional ab initio predictions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--AUGUSTUS_ab_initio"
          },
          "doc": "Purpose: Request AUGUSTUS predictions without hints alongside evidence-supported predictions.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Produce the predictions selected by the active mode; ES already uses ab initio predictions.\nConditions: The source tests defined(state): --noAUGUSTUS_ab_initio also enables this additional branch outside ES. Omit both spellings to avoid requesting it in evidence-supported modes. Additional augustus.ab_initio products can help inspect training but do not constitute accuracy validation.\nExample: Enable --AUGUSTUS_ab_initio.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_ab_initio"
          }
        },
        {
          "id": "neg_AUGUSTUS_ab_initio",
          "label": "Explicit negative Additional ab initio predictions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 164,
            "prefix": "--noAUGUSTUS_ab_initio"
          },
          "doc": "Purpose: This explicit negative spelling still enables additional ab initio predictions outside ES because the source tests whether the variable is defined. Omit both spellings to avoid requesting the extra branch; ES already uses ab initio predictions.\nValue: A separate native switch taking no value. True emits --noAUGUSTUS_ab_initio; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noAUGUSTUS_ab_initio only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noAUGUSTUS_ab_initio"
          }
        },
        {
          "id": "eval",
          "label": "Reference annotation for evaluation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 65,
            "prefix": "--eval",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare predictions with an independently prepared reference gene set.\nValue: A reference GTF on the same assembly and coordinate system.\nIf omitted: Do not request reference-based evaluation.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. Also supply eval_pseudo, using an actual empty GFF3 file when no pseudogene exclusions are wanted. Without it the native shell call shifts positional arguments and evaluation cannot be relied on. Reference provenance and scientific suitability remain the user responsibility.\nExample: Use \"reference.gtf\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--eval"
          }
        },
        {
          "id": "eval_pseudo",
          "label": "Pseudogene exclusion annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 66,
            "prefix": "--eval_pseudo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Exclude listed pseudogenes during reference evaluation.\nValue: A GFF3 pseudogene file; an actual empty file is permitted.\nIf omitted: The parser permits omission, but with eval the native command loses its second positional argument and later arguments shift.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. This form requires a file when eval is supplied to preserve the evaluator call. It is not a general prediction mask.\nExample: Use \"pseudogenes.gff3\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--eval_pseudo"
          }
        },
        {
          "id": "verbosity",
          "label": "BRAKER log detail",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "--verbosity"
          },
          "doc": "Purpose: Control the detail recorded by braker.pl.\nValue: 0 quiet, 1 warnings, 2 configuration, 3 major steps, 4 very detailed.\nIf omitted: Use 4.\nConditions: Subprograms may still produce diagnostics. Native branches also compare higher values; the documented 0..4 scale is not imposed as a parser restriction.\nExample: Use 3 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbosity"
          }
        },
        {
          "id": "downsampling_lambda",
          "label": "Training intron-count downsampling",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 68,
            "prefix": "--downsampling_lambda",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Adjust the Poisson model that reduces the dominance of genes with few introns.\nValue: Nonnegative numeric text. The exact literal 0 bypasses the call; 0.0 and 0e0 remain true strings in the Perl branch and still invoke the helper.\nIf omitted: Use 2.\nConditions: The string type deliberately preserves this native lexical distinction. Changing lambda changes the training set; it does not alter raw read subsampling.\nExample: Use \"2\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--downsampling_lambda"
          }
        },
        {
          "id": "splice_sites",
          "label": "Development splice-pattern list",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "AAAA",
                "AAAC",
                "AAAG",
                "AAAT",
                "AACA",
                "AACC",
                "AACG",
                "AACT",
                "AAGA",
                "AAGC",
                "AAGG",
                "AAGT",
                "AATA",
                "AATC",
                "AATG",
                "AATT",
                "ACAA",
                "ACAC",
                "ACAG",
                "ACAT",
                "ACCA",
                "ACCC",
                "ACCG",
                "ACCT",
                "ACGA",
                "ACGC",
                "ACGG",
                "ACGT",
                "ACTA",
                "ACTC",
                "ACTG",
                "ACTT",
                "AGAA",
                "AGAC",
                "AGAG",
                "AGAT",
                "AGCA",
                "AGCC",
                "AGCG",
                "AGCT",
                "AGGA",
                "AGGC",
                "AGGG",
                "AGGT",
                "AGTA",
                "AGTC",
                "AGTG",
                "AGTT",
                "ATAA",
                "ATAC",
                "ATAG",
                "ATAT",
                "ATCA",
                "ATCC",
                "ATCG",
                "ATCT",
                "ATGA",
                "ATGC",
                "ATGG",
                "ATGT",
                "ATTA",
                "ATTC",
                "ATTG",
                "ATTT",
                "CAAA",
                "CAAC",
                "CAAG",
                "CAAT",
                "CACA",
                "CACC",
                "CACG",
                "CACT",
                "CAGA",
                "CAGC",
                "CAGG",
                "CAGT",
                "CATA",
                "CATC",
                "CATG",
                "CATT",
                "CCAA",
                "CCAC",
                "CCAG",
                "CCAT",
                "CCCA",
                "CCCC",
                "CCCG",
                "CCCT",
                "CCGA",
                "CCGC",
                "CCGG",
                "CCGT",
                "CCTA",
                "CCTC",
                "CCTG",
                "CCTT",
                "CGAA",
                "CGAC",
                "CGAG",
                "CGAT",
                "CGCA",
                "CGCC",
                "CGCG",
                "CGCT",
                "CGGA",
                "CGGC",
                "CGGG",
                "CGGT",
                "CGTA",
                "CGTC",
                "CGTG",
                "CGTT",
                "CTAA",
                "CTAC",
                "CTAG",
                "CTAT",
                "CTCA",
                "CTCC",
                "CTCG",
                "CTCT",
                "CTGA",
                "CTGC",
                "CTGG",
                "CTGT",
                "CTTA",
                "CTTC",
                "CTTG",
                "CTTT",
                "GAAA",
                "GAAC",
                "GAAG",
                "GAAT",
                "GACA",
                "GACC",
                "GACG",
                "GACT",
                "GAGA",
                "GAGC",
                "GAGG",
                "GAGT",
                "GATA",
                "GATC",
                "GATG",
                "GATT",
                "GCAA",
                "GCAC",
                "GCAG",
                "GCAT",
                "GCCA",
                "GCCC",
                "GCCG",
                "GCCT",
                "GCGA",
                "GCGC",
                "GCGG",
                "GCGT",
                "GCTA",
                "GCTC",
                "GCTG",
                "GCTT",
                "GGAA",
                "GGAC",
                "GGAG",
                "GGAT",
                "GGCA",
                "GGCC",
                "GGCG",
                "GGCT",
                "GGGA",
                "GGGC",
                "GGGG",
                "GGGT",
                "GGTA",
                "GGTC",
                "GGTG",
                "GGTT",
                "GTAA",
                "GTAC",
                "GTAG",
                "GTAT",
                "GTCA",
                "GTCC",
                "GTCG",
                "GTCT",
                "GTGA",
                "GTGC",
                "GTGG",
                "GTGT",
                "GTTA",
                "GTTC",
                "GTTG",
                "GTTT",
                "TAAA",
                "TAAC",
                "TAAG",
                "TAAT",
                "TACA",
                "TACC",
                "TACG",
                "TACT",
                "TAGA",
                "TAGC",
                "TAGG",
                "TAGT",
                "TATA",
                "TATC",
                "TATG",
                "TATT",
                "TCAA",
                "TCAC",
                "TCAG",
                "TCAT",
                "TCCA",
                "TCCC",
                "TCCG",
                "TCCT",
                "TCGA",
                "TCGC",
                "TCGG",
                "TCGT",
                "TCTA",
                "TCTC",
                "TCTG",
                "TCTT",
                "TGAA",
                "TGAC",
                "TGAG",
                "TGAT",
                "TGCA",
                "TGCC",
                "TGCG",
                "TGCT",
                "TGGA",
                "TGGC",
                "TGGG",
                "TGGT",
                "TGTA",
                "TGTC",
                "TGTG",
                "TGTT",
                "TTAA",
                "TTAC",
                "TTAG",
                "TTAT",
                "TTCA",
                "TTCC",
                "TTCG",
                "TTCT",
                "TTGA",
                "TTGC",
                "TTGG",
                "TTGT",
                "TTTA",
                "TTTC",
                "TTTG",
                "TTTT"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "doc": "Purpose: Provide the development patterns that this release parses and validates when UTR is on.\nValue: One of the 256 four-base uppercase A/C/G/T patterns, for example GTAG. The form rejects a comma-list, lowercase or shorter spelling. To supply several separate occurrences use the braker-pattern-list form.\nIf omitted: Emit no flag; the native UTR branch assigns GTAG.\nConditions: The populated native splice array is never read or forwarded, so this does not change training examples or predictions in this fixed release. The native help comma-list spelling fails its character check. Lowercase is normalized natively; these forms use canonical uppercase four-base values. The implementation also admits some shorter strings, which are outside this documented pattern form. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here. This ordinary form binds one occurrence; the companion form binds a required explicit list.\nExample: Use \"GTAG\". The companion form demonstrates GTAG followed by ATAC as two native occurrences.",
          "taffish:cli": {
            "origin": "local",
            "long": "--splice_sites"
          },
          "inputBinding": {
            "prefix": "--splice_sites",
            "position": 69
          }
        },
        {
          "id": "flanking_DNA",
          "label": "Training sequence flank size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--flanking_DNA"
          },
          "doc": "Purpose: Set the flanking sequence added in GTF-to-GenBank training conversion, including the UTR conversion path.\nValue: An integer length in bases.\nIf omitted: Use min(floor(mean gene span / 2), 10000).\nConditions: Consumed by ordinary training as well as UTR work; it is not restricted to AUGUSTUS_hints_preds. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use 1000 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--flanking_DNA"
          }
        },
        {
          "id": "stranded",
          "label": "RNA library coverage strands",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 71,
            "prefix": "--stranded",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Associate each BAM with its coverage strand for UTR evidence.\nValue: One comma-separated string of +, - or . in BAM order; . means unstranded.\nIf omitted: Treat coverage as unstranded.\nConditions: Give exactly one value per BAM. Only the first native occurrence is used; later repetitions are discarded. When mixed with stranded libraries, coverage from . libraries participates in prediction but not UTR training examples. Intron hints are still generated as unstranded. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"+,-\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stranded"
          }
        },
        {
          "id": "checkSoftware",
          "label": "Check configured tool paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 72,
            "prefix": "--checkSoftware"
          },
          "doc": "Purpose: Run the early software-path setup and stop before full input and pipeline checks.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Continue to full checks and the selected analysis.\nConditions: This is not a no-write query: explicit workingdir creation and AUGUSTUS config copy/chmod can occur first. It exits before check_upfront and check_options, so success does not establish every dependency or valid data.\nExample: Enable --checkSoftware.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkSoftware"
          }
        },
        {
          "id": "neg_checkSoftware",
          "label": "Explicit negative Check configured tool paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 172,
            "prefix": "--nocheckSoftware"
          },
          "doc": "Purpose: Reset the parsed state for --checkSoftware to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nocheckSoftware; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nocheckSoftware only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nocheckSoftware"
          }
        },
        {
          "id": "nocleanup",
          "label": "Retain ordinary intermediates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 73,
            "prefix": "--nocleanup"
          },
          "doc": "Purpose: Disable the main deletion of intermediates normally removed after success.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Remove the ordinary unneeded intermediates.\nConditions: The later recursive deletion of empty files still runs. Use a directory dedicated to this analysis, never a general data tree.\nExample: Enable --nocleanup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nocleanup"
          }
        },
        {
          "id": "neg_nocleanup",
          "label": "Explicit negative Retain ordinary intermediates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 173,
            "prefix": "--nonocleanup"
          },
          "doc": "Purpose: Reset the parsed state for --nocleanup to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nonocleanup; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nonocleanup only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nonocleanup"
          }
        },
        {
          "id": "grass",
          "label": "Parsed grass-model development flag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 74,
            "prefix": "--grass"
          },
          "doc": "Purpose: Set the declared grass switch retained by this release.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Leave that switch unset.\nConditions: The source has no use of this variable beyond declaration and parsing; the help states that grass support is unimplemented. Do not expect a model change.\nExample: Enable --grass.",
          "taffish:cli": {
            "origin": "local",
            "long": "--grass"
          }
        },
        {
          "id": "neg_grass",
          "label": "Explicit negative Parsed grass-model development flag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 174,
            "prefix": "--nograss"
          },
          "doc": "Purpose: Reset the parsed state for --grass to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nograss; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. The grass state has no implemented consumer.\nExample: Enable --nograss only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nograss"
          }
        },
        {
          "id": "transmasked_fasta",
          "label": "Alternative masked GeneMark genome",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 75,
            "prefix": "--transmasked_fasta",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a separately transmasked genome for GeneMark training/prediction.\nValue: A DNA FASTA corresponding to the same reference coordinate system.\nIf omitted: Use the regular genome sequence.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. This is an expert GeneMark input override, not a replacement reference for all AUGUSTUS and hints steps. This override is forwarded only in legacy ES/ET/EP paths; the fresh ETP invocation does not consume it.\nExample: Use \"genome.transmasked.fa\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--transmasked_fasta"
          }
        },
        {
          "id": "min_contig",
          "label": "Minimum GeneMark contig length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 76,
            "prefix": "--min_contig"
          },
          "doc": "Purpose: Set the minimum contig length passed to GeneMark.\nValue: An integer length in bases.\nIf omitted: Leave the mode-specific GeneMark default unchanged.\nConditions: May be useful after transmasking introduces short contigs. It does not globally remove contigs from every downstream output. This override is forwarded only in legacy ES/ET/EP paths; the fresh ETP invocation does not consume it.\nExample: Use 10000 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_contig"
          }
        },
        {
          "id": "makehub",
          "label": "Generate local genome-browser hub files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 77,
            "prefix": "--makehub"
          },
          "doc": "Purpose: Invoke MakeHub to construct browser-track files from prediction results.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Do not create a browser hub.\nConditions: Requires email, a working MakeHub installation and conversion utilities. It writes local files and does not upload or publish them. The fixed /opt/MakeHub lacks bigGenePred.as and cytoBand.as; although BRAKER passes -P, a helper key mismatch still requires both and attempts HTTP retrieval if absent. Before offline use, stage both files in <run-root>/tmp-hub_<actual-species>/: the run root is workingdir when supplied, otherwise ./braker. For the example use braker-run/tmp-hub_example_species/. Species renaming changes this directory name. Hub generation and these external schemas have not been tested here.\nExample: Enable --makehub.",
          "taffish:cli": {
            "origin": "local",
            "long": "--makehub"
          }
        },
        {
          "id": "neg_makehub",
          "label": "Explicit negative Generate local genome-browser hub files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 177,
            "prefix": "--nomakehub"
          },
          "doc": "Purpose: Reset the parsed state for --makehub to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --nomakehub; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --nomakehub only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nomakehub"
          }
        },
        {
          "id": "email",
          "label": "Track-hub contact address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 78,
            "prefix": "--email",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Provide the contact address written into a generated browser track hub.\nValue: A contact email address.\nIf omitted: No contact is provided; makehub requires one.\nConditions: The address becomes part of the hub metadata. Creating local hub files does not publish them.\nExample: Use \"maintainer@example.org\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--email"
          }
        },
        {
          "id": "version",
          "label": "Read upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 79,
            "prefix": "--version"
          },
          "doc": "Purpose: Print braker.pl version 3.0.8 and exit before path setup.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Do not select the version query.\nConditions: This upstream version differs from the full package version 3.0.8-r1. help takes priority if both are requested.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "neg_version",
          "label": "Explicit negative Read upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 179,
            "prefix": "--noversion"
          },
          "doc": "Purpose: Reset the parsed state for --version to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noversion; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noversion only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noversion"
          }
        },
        {
          "id": "translation_table",
          "label": "Genetic code selection",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--translation_table"
          },
          "doc": "Purpose: Change the genetic code used by the supported AUGUSTUS-related paths.\nValue: A table number: 1, 6, 10, 12, 25, 26, 27, 28, 29, 30 or 31.\nIf omitted: Use 1.\nConditions: The native help marks nonstandard-code support incomplete because GeneMark does not consistently switch. A permitted number is not evidence that the complete pipeline supports that code.\nExample: Use 1 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--translation_table"
          }
        },
        {
          "id": "skip_fixing_broken_genes",
          "label": "Skip in-frame-stop repair",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 81,
            "prefix": "--skip_fixing_broken_genes"
          },
          "doc": "Purpose: Avoid the postprocessing that attempts to repair predicted genes containing in-frame stop codons.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Run the repair step when applicable.\nConditions: This must also be enabled when skipGetAnnoFromFasta is used. The native help discourages skipping repair. It can avoid the associated cdbfasta/cdbyank dependency, but does not disable all Python-based processing.\nExample: Enable --skip_fixing_broken_genes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_fixing_broken_genes"
          }
        },
        {
          "id": "neg_skip_fixing_broken_genes",
          "label": "Explicit negative Skip in-frame-stop repair",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 181,
            "prefix": "--noskip_fixing_broken_genes"
          },
          "doc": "Purpose: Reset the parsed state for --skip_fixing_broken_genes to false. Subsequent mode inference or implied options can still alter the final behavior; see the positive setting and chosen task.\nValue: A separate native switch taking no value. True emits --noskip_fixing_broken_genes; false or omission emits nothing.\nIf omitted: Do not explicitly reset this native setting.\nConditions: This field is different from setting the positive field false. These forms require choosing at most one spelling. \nExample: Enable --noskip_fixing_broken_genes only when its stated effect is intended.",
          "taffish:cli": {
            "origin": "local",
            "long": "--noskip_fixing_broken_genes"
          }
        },
        {
          "id": "gc_probability",
          "label": "GC donor splice probability",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 82,
            "prefix": "--gc_probability"
          },
          "doc": "Purpose: Override the probability passed to GeneMark for a GC donor splice site.\nValue: A probability between 0 and 1.\nIf omitted: Use 0.001.\nConditions: This is a biological model setting, not a genomic GC-content estimate. Selection must be justified for the organism. This override is forwarded only in legacy ES/ET/EP paths; the fresh ETP invocation does not consume it.\nExample: Use 0.001 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gc_probability"
          }
        },
        {
          "id": "gm_max_intergenic",
          "label": "Maximum GeneMark intergenic span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 83,
            "prefix": "--gm_max_intergenic"
          },
          "doc": "Purpose: Override the GeneMark maximum intergenic region length.\nValue: An integer length in bases.\nIf omitted: Let GeneMark determine its default.\nConditions: An expert model setting forwarded only to the relevant GeneMark invocation. This override is forwarded only in legacy ES/ET/EP paths; the fresh ETP invocation does not consume it.\nExample: Use 10000 with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gm_max_intergenic"
          }
        },
        {
          "id": "gmetp_results_dir",
          "label": "Complete previous GeneMark-ETP run",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 84,
            "prefix": "--gmetp_results_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Resume after GeneMark-ETP by recovering predictions, training genes and evidence from a previous run.\nValue: The intact GeneMark-ETP directory from a compatible BRAKER run, including proteins.fa/nonhc and rnaseq/hints layout.\nIf omitted: Run GeneMark-ETP when that mode is selected, unless the explicit three-file resume path is supplied.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. A directory containing only genemark.gtf and training.gtf is insufficient. The helper has fragile nonstandard-directory discovery and does not propagate every child failure; preserve the original layout and inspect recovered hints. The implied ETP skip rejects RNA IDs/directories, prot_seq and a separately supplied hints list.\nExample: Use \"/data/previous/GeneMark-ETP\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gmetp_results_dir"
          }
        },
        {
          "id": "traingenes",
          "label": "Existing training gene set",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 85,
            "prefix": "--traingenes",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace the training genes otherwise selected from GeneMark predictions.\nValue: A compatible training.gtf file with supported gene structures on the input assembly.\nIf omitted: Select training genes from the current or reused GeneMark output.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. When manually resuming ETP, provide this together with geneMarkGtf and the previous hints file.\nExample: Use \"training.gtf\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--traingenes"
          }
        },
        {
          "id": "rnaseq_sets_ids",
          "label": "RNA library identifiers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 86,
            "prefix": "--rnaseq_sets_ids",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Find locally prepared RNA libraries by identifier, or queue missing identifiers for SRA retrieval.\nValue: Library IDs in One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Do not search or download RNA libraries by ID.\nConditions: Discovery searches rnaseq_sets_dirs plus rnaseq/fastq and rnaseq/bam under the explicit workingdir, or under the invocation directory when workingdir is omitted. In that default case the cache is outside the braker/ result directory. Prepare one unambiguous ID.bam, ID.fastq or matching ID_1.fastq and ID_2.fastq per ID; missing local data can trigger SRA downloads. No download was tested. Explicit or implied skipGeneMark-ETP rejects these IDs, including when skipAllTraining enables that skip.\nExample: Use \"sample1,sample2\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rnaseq_sets_ids"
          }
        },
        {
          "id": "rnaseq_sets_dirs",
          "label": "Directories containing RNA libraries",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 87,
            "prefix": "--rnaseq_sets_dirs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Point ID-based discovery to prepared local RNA data.\nValue: Existing directory paths in One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Search the rnaseq caches under explicit workingdir or, if omitted, under the invocation directory rather than its braker/ result child.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. Use the canonical plural spelling: the singular in native help is only a default Getopt abbreviation and fails under POSIXLY_CORRECT. Requires rnaseq_sets_ids. Explicit or implied skipGeneMark-ETP rejects these directories.\nExample: Use \"/data/rna\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rnaseq_sets_dirs"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report.",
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
          "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep stderr together with braker.log and per-tool logs. An early path check or a successful child exit is not proof that all prediction products are valid."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only capture.stdout is collected. Retrieve the dedicated run directory and any configuration changes separately; no prediction or training product has been validated by this partial authoring checkpoint."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl"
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
                "input": "alternatives_from_evidence"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "AUGUSTUS_BIN_PATH"
              },
              {
                "input": "AUGUSTUS_SCRIPTS_PATH"
              },
              {
                "input": "DIAMOND_PATH"
              },
              {
                "input": "BLAST_PATH"
              },
              {
                "input": "PYTHON3_PATH"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "CDBTOOLS_PATH"
              },
              {
                "input": "MAKEHUB_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "BAMTOOLS_PATH"
              },
              {
                "input": "SRATOOLS_PATH"
              },
              {
                "input": "HISAT2_PATH"
              },
              {
                "input": "threads"
              },
              {
                "input": "fungus"
              },
              {
                "input": "neg_fungus"
              },
              {
                "input": "extrinsicCfgFiles"
              },
              {
                "input": "GENEMARK_PATH"
              },
              {
                "input": "PROTHINT_PATH"
              },
              {
                "input": "TSEBRA_PATH"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "genome"
              },
              {
                "input": "gff3"
              },
              {
                "input": "hints"
              },
              {
                "input": "optCfgFile"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "neg_overwrite"
              },
              {
                "input": "SAMTOOLS_PATH"
              },
              {
                "input": "COMPLEASM_PATH"
              },
              {
                "input": "busco_lineage"
              },
              {
                "input": "skipGeneMark_ES"
              },
              {
                "input": "neg_skipGeneMark_ES"
              },
              {
                "input": "skipGeneMark_ET"
              },
              {
                "input": "neg_skipGeneMark_ET"
              },
              {
                "input": "skipGeneMark_EP"
              },
              {
                "input": "neg_skipGeneMark_EP"
              },
              {
                "input": "skipGeneMark_ETP"
              },
              {
                "input": "neg_skipGeneMark_ETP"
              },
              {
                "input": "skipOptimize"
              },
              {
                "input": "neg_skipOptimize"
              },
              {
                "input": "skipIterativePrediction"
              },
              {
                "input": "neg_skipIterativePrediction"
              },
              {
                "input": "skipAllTraining"
              },
              {
                "input": "neg_skipAllTraining"
              },
              {
                "input": "skipGetAnnoFromFasta"
              },
              {
                "input": "neg_skipGetAnnoFromFasta"
              },
              {
                "input": "species"
              },
              {
                "input": "softmasking_off"
              },
              {
                "input": "neg_softmasking_off"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "neg_useexisting"
              },
              {
                "input": "UTR"
              },
              {
                "input": "addUTR"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "filterOutShort"
              },
              {
                "input": "neg_filterOutShort"
              },
              {
                "input": "crf"
              },
              {
                "input": "neg_crf"
              },
              {
                "input": "keepCrf"
              },
              {
                "input": "neg_keepCrf"
              },
              {
                "input": "nice"
              },
              {
                "input": "neg_nice"
              },
              {
                "input": "help"
              },
              {
                "input": "neg_help"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "augustus_args"
              },
              {
                "input": "rounds"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "esmode"
              },
              {
                "input": "neg_esmode"
              },
              {
                "input": "AUGUSTUS_ab_initio"
              },
              {
                "input": "neg_AUGUSTUS_ab_initio"
              },
              {
                "input": "eval"
              },
              {
                "input": "eval_pseudo"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "downsampling_lambda"
              },
              {
                "input": "splice_sites"
              },
              {
                "input": "flanking_DNA"
              },
              {
                "input": "stranded"
              },
              {
                "input": "checkSoftware"
              },
              {
                "input": "neg_checkSoftware"
              },
              {
                "input": "nocleanup"
              },
              {
                "input": "neg_nocleanup"
              },
              {
                "input": "grass"
              },
              {
                "input": "neg_grass"
              },
              {
                "input": "transmasked_fasta"
              },
              {
                "input": "min_contig"
              },
              {
                "input": "makehub"
              },
              {
                "input": "neg_makehub"
              },
              {
                "input": "email"
              },
              {
                "input": "version"
              },
              {
                "input": "neg_version"
              },
              {
                "input": "translation_table"
              },
              {
                "input": "skip_fixing_broken_genes"
              },
              {
                "input": "neg_skip_fixing_broken_genes"
              },
              {
                "input": "gc_probability"
              },
              {
                "input": "gm_max_intergenic"
              },
              {
                "input": "gmetp_results_dir"
              },
              {
                "input": "traingenes"
              },
              {
                "input": "rnaseq_sets_ids"
              },
              {
                "input": "rnaseq_sets_dirs"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "analysis-genome",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "genome"
              }
            },
            "doc": "Analysis requires the reference genome; early help/version and checkSoftware have separate paths.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "alternatives_from_evidence-values",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "alternatives_from_evidence"
                  },
                  "value": "true"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "alternatives_from_evidence"
                  },
                  "value": "false"
                }
              ]
            },
            "doc": "Use one of the values accepted by the fixed source.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "alternatives_from_evidence"
                  }
                }
              ]
            }
          },
          {
            "key": "UTR-values",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "UTR"
                  },
                  "value": "on"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "UTR"
                  },
                  "value": "off"
                }
              ]
            },
            "doc": "Use one of the values accepted by the fixed source.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "UTR"
                  }
                }
              ]
            }
          },
          {
            "key": "addUTR-values",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "addUTR"
                  },
                  "value": "on"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "addUTR"
                  },
                  "value": "off"
                }
              ]
            },
            "doc": "Use one of the values accepted by the fixed source.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "addUTR"
                  }
                }
              ]
            }
          },
          {
            "key": "translation_table-values",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 6
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 10
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 12
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 25
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 26
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 27
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 28
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 29
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 30
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "translation_table"
                  },
                  "value": 31
                }
              ]
            },
            "doc": "Use one of the values accepted by the fixed source.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "translation_table"
                  }
                }
              ]
            }
          },
          {
            "key": "utr-needs-bam-softmask",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bam"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "softmasking_off"
                    }
                  }
                }
              ]
            },
            "doc": "UTR training needs BAM coverage and enabled repeat softmasking.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "UTR"
                  },
                  "value": "on"
                }
              ]
            }
          },
          {
            "key": "add-utr-needs-bam",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "bam"
              }
            },
            "doc": "UTR addition requires BAM coverage.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "addUTR"
                  },
                  "value": "on"
                }
              ]
            }
          },
          {
            "key": "one-utr-mode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "UTR"
                    },
                    "value": "on"
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "addUTR"
                    },
                    "value": "on"
                  }
                ]
              }
            },
            "doc": "Native UTR and addUTR cannot both be on.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "hub-contact",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "email"
              }
            },
            "doc": "A local track hub needs contact metadata.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "checkSoftware"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "makehub"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "es-excludes-evidence",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "bam"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "hints"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "prot_seq"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "gmetp_results_dir"
                    }
                  }
                }
              ]
            },
            "doc": "The native ES mode rejects these extrinsic inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "esmode"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "skip-fasta-needs-skip-repair",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "skip_fixing_broken_genes"
              },
              "value": true
            },
            "doc": "The native repair step requires FASTA conversion, so disable repair explicitly when skipping the guarded conversion.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "skipGetAnnoFromFasta"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "evaluation-keeps-pseudogene-position",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "eval_pseudo"
              }
            },
            "doc": "Supply an actual GFF3 file, possibly empty, to prevent the native unquoted evaluator command from shifting positional arguments.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "eval"
                  }
                }
              ]
            }
          },
          {
            "key": "rna-directories-need-ids",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "rnaseq_sets_ids"
              }
            },
            "doc": "Directory-based RNA discovery requires the library IDs.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "rnaseq_sets_dirs"
                  }
                }
              ]
            }
          },
          {
            "key": "etp-reuse-inputs",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "rnaseq_sets_ids"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "rnaseq_sets_dirs"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "prot_seq"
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
                          "input": "hints"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "gmetp_results_dir"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "The native explicit or implied ETP skip rejects RNA IDs/directories, protein FASTA and simultaneous hints plus full ETP-directory reuse.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "skipGeneMark_ETP"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "skipAllTraining"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "AUGUSTUS_hints_preds"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gmetp_results_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "geneMarkGtf"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hints"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "traingenes"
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
            "key": "one-spelling-fungus",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "fungus"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_fungus"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-overwrite",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "overwrite"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_overwrite"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipGeneMark_ES",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipGeneMark_ES"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipGeneMark_ES"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipGeneMark_ET",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipGeneMark_ET"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipGeneMark_ET"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipGeneMark_EP",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipGeneMark_EP"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipGeneMark_EP"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipGeneMark_ETP",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipGeneMark_ETP"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipGeneMark_ETP"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipOptimize",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipOptimize"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipOptimize"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipIterativePrediction",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipIterativePrediction"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipIterativePrediction"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipAllTraining",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipAllTraining"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipAllTraining"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skipGetAnnoFromFasta",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skipGetAnnoFromFasta"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skipGetAnnoFromFasta"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-softmasking_off",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "softmasking_off"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_softmasking_off"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-useexisting",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_useexisting"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-filterOutShort",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "filterOutShort"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_filterOutShort"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-crf",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "crf"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_crf"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-keepCrf",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "keepCrf"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_keepCrf"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-nice",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "nice"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_nice"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-help",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_help"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-esmode",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_esmode"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-AUGUSTUS_ab_initio",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "AUGUSTUS_ab_initio"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_AUGUSTUS_ab_initio"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-checkSoftware",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "checkSoftware"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_checkSoftware"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-nocleanup",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "nocleanup"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_nocleanup"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-grass",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "grass"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_grass"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-makehub",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "makehub"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_makehub"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-version",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_version"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "one-spelling-skip_fixing_broken_genes",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "skip_fixing_broken_genes"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "neg_skip_fixing_broken_genes"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "These forms require one deliberate spelling. Native last-option handling is not modeled as two independent settings.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native options",
            "doc": "No dataset or analysis writes are needed; native --help returns the fixed usage text on stdout. Leave stdin unused. ",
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
                "doc": "No dataset or analysis writes are needed; native --help returns the fixed usage text on stdout. Leave stdin unused. ",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "No dataset; report braker.pl 3.0.8 on stdout, not package revision identity. Leave stdin unused. ",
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
                "doc": "No dataset; report braker.pl 3.0.8 on stdout, not package revision identity. Leave stdin unused. ",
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
                      "op": "eq",
                      "ref": {
                        "input": "version"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "es",
            "label": "Annotate from the genome only",
            "doc": "Prepare a repeat-softmasked genome and a private writable complete AUGUSTUS config tree. The species name is new in that tree. No RNA or protein evidence is used. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              },
              {
                "input": "AUGUSTUS_BIN_PATH"
              },
              {
                "input": "AUGUSTUS_SCRIPTS_PATH"
              },
              {
                "input": "DIAMOND_PATH"
              },
              {
                "input": "BLAST_PATH"
              },
              {
                "input": "PYTHON3_PATH"
              },
              {
                "input": "CDBTOOLS_PATH"
              },
              {
                "input": "threads"
              },
              {
                "input": "fungus"
              },
              {
                "input": "gff3"
              },
              {
                "input": "overwrite"
              },
              {
                "input": "skipOptimize"
              },
              {
                "input": "skipGetAnnoFromFasta"
              },
              {
                "input": "skip_fixing_broken_genes"
              },
              {
                "input": "softmasking_off"
              },
              {
                "input": "crf"
              },
              {
                "input": "keepCrf"
              },
              {
                "input": "nice"
              },
              {
                "input": "rounds"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "downsampling_lambda"
              },
              {
                "input": "flanking_DNA"
              },
              {
                "input": "nocleanup"
              },
              {
                "input": "grass"
              },
              {
                "input": "transmasked_fasta"
              },
              {
                "input": "min_contig"
              },
              {
                "input": "translation_table"
              },
              {
                "input": "gc_probability"
              },
              {
                "input": "gm_max_intergenic"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a repeat-softmasked genome and a private writable complete AUGUSTUS config tree. The species name is new in that tree. No RNA or protein evidence is used. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-AUGUSTUS_BIN_PATH",
                "doc": "Use --AUGUSTUS_BIN_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_BIN_PATH"
                    },
                    "value": "/opt/Augustus/bin"
                  }
                ]
              },
              {
                "key": "option-AUGUSTUS_SCRIPTS_PATH",
                "doc": "Use --AUGUSTUS_SCRIPTS_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_SCRIPTS_PATH"
                    },
                    "value": "/opt/Augustus/scripts"
                  }
                ]
              },
              {
                "key": "option-DIAMOND_PATH",
                "doc": "Use --DIAMOND_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "DIAMOND_PATH"
                    },
                    "value": "/opt/ETP/tools"
                  }
                ]
              },
              {
                "key": "option-BLAST_PATH",
                "doc": "Use --BLAST_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "BLAST_PATH"
                    },
                    "value": "/data/tools/blast/bin"
                  }
                ]
              },
              {
                "key": "option-PYTHON3_PATH",
                "doc": "Use --PYTHON3_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "PYTHON3_PATH"
                    },
                    "value": "/opt/conda/bin"
                  }
                ]
              },
              {
                "key": "option-CDBTOOLS_PATH",
                "doc": "Use --CDBTOOLS_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "CDBTOOLS_PATH"
                    },
                    "value": "/opt/cdbfasta"
                  }
                ]
              },
              {
                "key": "option-threads",
                "doc": "Use --threads for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "option-fungus",
                "doc": "Use --fungus for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fungus"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-gff3",
                "doc": "Use --gff3 for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gff3"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-overwrite",
                "doc": "Use --overwrite for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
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
                "key": "option-skipOptimize",
                "doc": "Use --skipOptimize for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skipOptimize"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-skipGetAnnoFromFasta",
                "doc": "Use --skipGetAnnoFromFasta for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skipGetAnnoFromFasta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_fixing_broken_genes"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-softmasking_off",
                "doc": "Use --softmasking_off for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "softmasking_off"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-crf",
                "doc": "Use --crf for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "crf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-keepCrf",
                "doc": "Use --keepCrf for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "keepCrf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "crf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-nice",
                "doc": "Use --nice for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nice"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-rounds",
                "doc": "Use --rounds for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rounds"
                    },
                    "value": 5
                  }
                ]
              },
              {
                "key": "option-verbosity",
                "doc": "Use --verbosity for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbosity"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "option-downsampling_lambda",
                "doc": "Use --downsampling_lambda for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "downsampling_lambda"
                    },
                    "value": "2"
                  }
                ]
              },
              {
                "key": "option-flanking_DNA",
                "doc": "Use --flanking_DNA for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "flanking_DNA"
                    },
                    "value": 1000
                  }
                ]
              },
              {
                "key": "option-nocleanup",
                "doc": "Use --nocleanup for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nocleanup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-grass",
                "doc": "Use --grass for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "grass"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-transmasked_fasta",
                "doc": "Use --transmasked_fasta for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "transmasked_fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.transmasked.fa"
                    }
                  }
                ]
              },
              {
                "key": "option-min_contig",
                "doc": "Use --min_contig for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "min_contig"
                    },
                    "value": 10000
                  }
                ]
              },
              {
                "key": "option-translation_table",
                "doc": "Use --translation_table for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "translation_table"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "option-skip_fixing_broken_genes",
                "doc": "Use --skip_fixing_broken_genes for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_fixing_broken_genes"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-gc_probability",
                "doc": "Use --gc_probability for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gc_probability"
                    },
                    "value": 0.001
                  }
                ]
              },
              {
                "key": "option-gm_max_intergenic",
                "doc": "Use --gm_max_intergenic for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gm_max_intergenic"
                    },
                    "value": 10000
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-es",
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
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "genome"
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "prot_seq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "et-bam",
            "label": "Annotate with RNA alignments",
            "doc": "Prepare matching RNA-seq BAM alignments and the assembly. The example explicitly mounts /data with rna1.bam and rna2.bam; no protein evidence is supplied. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "alternatives_from_evidence"
              },
              {
                "input": "BAMTOOLS_PATH"
              },
              {
                "input": "neg_fungus"
              },
              {
                "input": "extrinsicCfgFiles"
              },
              {
                "input": "optCfgFile"
              },
              {
                "input": "neg_overwrite"
              },
              {
                "input": "neg_skipGeneMark_ES"
              },
              {
                "input": "neg_skipGeneMark_ET"
              },
              {
                "input": "neg_skipGeneMark_EP"
              },
              {
                "input": "neg_skipGeneMark_ETP"
              },
              {
                "input": "neg_skipOptimize"
              },
              {
                "input": "neg_skipAllTraining"
              },
              {
                "input": "neg_skipGetAnnoFromFasta"
              },
              {
                "input": "neg_softmasking_off"
              },
              {
                "input": "neg_useexisting"
              },
              {
                "input": "filterOutShort"
              },
              {
                "input": "neg_filterOutShort"
              },
              {
                "input": "neg_crf"
              },
              {
                "input": "neg_keepCrf"
              },
              {
                "input": "neg_nice"
              },
              {
                "input": "neg_help"
              },
              {
                "input": "augustus_args"
              },
              {
                "input": "neg_esmode"
              },
              {
                "input": "neg_checkSoftware"
              },
              {
                "input": "neg_nocleanup"
              },
              {
                "input": "neg_grass"
              },
              {
                "input": "neg_makehub"
              },
              {
                "input": "neg_version"
              },
              {
                "input": "neg_skip_fixing_broken_genes"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare matching RNA-seq BAM alignments and the assembly. The example explicitly mounts /data with rna1.bam and rna2.bam; no protein evidence is supplied. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  }
                ]
              },
              {
                "key": "option-alternatives_from_evidence",
                "doc": "Use --alternatives-from-evidence for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "alternatives_from_evidence"
                    },
                    "value": "true"
                  }
                ]
              },
              {
                "key": "option-BAMTOOLS_PATH",
                "doc": "Use --BAMTOOLS_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "BAMTOOLS_PATH"
                    },
                    "value": "/usr/bin"
                  }
                ]
              },
              {
                "key": "option-neg_fungus",
                "doc": "Use --nofungus for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_fungus"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-extrinsicCfgFiles",
                "doc": "Use --extrinsicCfgFiles for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "extrinsicCfgFiles"
                    },
                    "value": "/data/config/rnaseq.cfg"
                  }
                ]
              },
              {
                "key": "option-optCfgFile",
                "doc": "Use --optCfgFile for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "optCfgFile"
                    },
                    "value": {
                      "class": "File",
                      "location": "expert.cfg"
                    }
                  }
                ]
              },
              {
                "key": "option-neg_overwrite",
                "doc": "Use --nooverwrite for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_overwrite"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipGeneMark_ES",
                "doc": "Use --noskipGeneMark-ES for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipGeneMark_ES"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipGeneMark_ET",
                "doc": "Use --noskipGeneMark-ET for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipGeneMark_ET"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipGeneMark_EP",
                "doc": "Use --noskipGeneMark-EP for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipGeneMark_EP"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipGeneMark_ETP",
                "doc": "Use --noskipGeneMark-ETP for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipGeneMark_ETP"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipOptimize",
                "doc": "Use --noskipOptimize for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipOptimize"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipAllTraining",
                "doc": "Use --noskipAllTraining for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipAllTraining"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipGetAnnoFromFasta",
                "doc": "Use --noskipGetAnnoFromFasta for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skipGetAnnoFromFasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_softmasking_off",
                "doc": "Use --nosoftmasking_off for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_softmasking_off"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_useexisting",
                "doc": "Use --nouseexisting for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_useexisting"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-filterOutShort",
                "doc": "Use --filterOutShort for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "filterOutShort"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_filterOutShort",
                "doc": "Use --nofilterOutShort for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_filterOutShort"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_crf",
                "doc": "Use --nocrf for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_crf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_keepCrf",
                "doc": "Use --nokeepCrf for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_keepCrf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_nice",
                "doc": "Use --nonice for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_nice"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_help",
                "doc": "Use --nohelp for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_help"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-augustus_args",
                "doc": "Use --augustus_args for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "augustus_args"
                    },
                    "value": "--genemodel=complete"
                  }
                ]
              },
              {
                "key": "option-neg_esmode",
                "doc": "Use --noesmode for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_esmode"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_checkSoftware",
                "doc": "Use --nocheckSoftware for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_checkSoftware"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_nocleanup",
                "doc": "Use --nonocleanup for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_nocleanup"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_grass",
                "doc": "Use --nograss for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_grass"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_makehub",
                "doc": "Use --nomakehub for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_makehub"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_version",
                "doc": "Use --noversion for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_version"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skip_fixing_broken_genes",
                "doc": "Use --noskip_fixing_broken_genes for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_skip_fixing_broken_genes"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-et-bam",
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
                            },
                            {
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
                                    "input": "bam"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "prot_seq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "et-hints",
            "label": "Annotate with RNA intron hints",
            "doc": "Prepare valid RNA-only nine-column hints with src=E and sufficient supported introns; this input content selects ET, not mixed ETP. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare valid RNA-only nine-column hints with src=E and sufficient supported introns; this input content selects ET, not mixed ETP. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": "/data/rna-hints.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-et-hints",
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
                            },
                            {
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
                                    "input": "hints"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "prot_seq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "ep-proteins",
            "label": "Annotate with protein sequences",
            "doc": "Prepare the genome and an appropriate protein FASTA database. ProtHint generates protein evidence; do not add RNA evidence in this scenario. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "PROTHINT_PATH"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the genome and an appropriate protein FASTA database. ProtHint generates protein evidence; do not add RNA evidence in this scenario. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  }
                ]
              },
              {
                "key": "option-PROTHINT_PATH",
                "doc": "Use --PROTHINT_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "PROTHINT_PATH"
                    },
                    "value": "/opt/ETP/bin/gmes/ProtHint/bin"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ep-proteins",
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
                            },
                            {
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
                                    "input": "prot_seq"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "skipIterativePrediction"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "neg_skipIterativePrediction"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "ep-hints",
            "label": "Annotate with existing protein hints",
            "doc": "Prepare ProtHint prothint_augustus.gff with src=P and no RNA evidence; matching high-confidence protein support selects EP. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare ProtHint prothint_augustus.gff with src=P and no RNA evidence; matching high-confidence protein support selects EP. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": "/data/prothint_augustus.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ep-hints",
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
                            },
                            {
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
                                    "input": "hints"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "prot_seq"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "ep-single-pass",
            "label": "Skip the second protein iteration",
            "doc": "Prepare the same EP genome and protein database. The positive or explicit negative spelling both define the native state and skip the second iteration; omit both to retain it. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "skipIterativePrediction"
              },
              {
                "input": "neg_skipIterativePrediction"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "skipIterativePrediction"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the same EP genome and protein database. The positive or explicit negative spelling both define the native state and skip the second iteration; omit both to retain it. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "skipIterativePrediction"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_skipIterativePrediction",
                "doc": "Use --noskipIterativePrediction for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "neg_skipIterativePrediction"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ep-single-pass",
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
                                },
                                {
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
                                        "input": "prot_seq"
                                      }
                                    }
                                  ]
                                }
                              ]
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "emitted",
                                "ref": {
                                  "input": "checkSoftware"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "skipIterativePrediction"
                              },
                              "value": true
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "neg_skipIterativePrediction"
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
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "etp",
            "label": "Combine RNA and protein evidence",
            "doc": "Prepare the same genome, protein database and RNA BAMs with spliced-read XS tags. Both data types are needed for a fresh GeneMark-ETP run; generic mixed hints cannot replace them. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "GENEMARK_PATH"
              },
              {
                "input": "TSEBRA_PATH"
              },
              {
                "input": "SAMTOOLS_PATH"
              },
              {
                "input": "COMPLEASM_PATH"
              },
              {
                "input": "busco_lineage"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "prot_seq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the same genome, protein database and RNA BAMs with spliced-read XS tags. Both data types are needed for a fresh GeneMark-ETP run; generic mixed hints cannot replace them. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  }
                ]
              },
              {
                "key": "option-GENEMARK_PATH",
                "doc": "Use --GENEMARK_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "GENEMARK_PATH"
                    },
                    "value": "/opt/ETP/bin"
                  }
                ]
              },
              {
                "key": "option-TSEBRA_PATH",
                "doc": "Use --TSEBRA_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "TSEBRA_PATH"
                    },
                    "value": "/opt/TSEBRA/bin"
                  }
                ]
              },
              {
                "key": "option-SAMTOOLS_PATH",
                "doc": "Use --SAMTOOLS_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "SAMTOOLS_PATH"
                    },
                    "value": "/usr/bin"
                  }
                ]
              },
              {
                "key": "option-COMPLEASM_PATH",
                "doc": "Use --COMPLEASM_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "COMPLEASM_PATH"
                    },
                    "value": "/opt/compleasm_kit"
                  },
                  {
                    "ref": {
                      "input": "busco_lineage"
                    },
                    "value": "embryophyta_odb10"
                  }
                ]
              },
              {
                "key": "option-busco_lineage",
                "doc": "Use --busco_lineage for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "busco_lineage"
                    },
                    "value": "embryophyta_odb10"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-etp",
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
                            },
                            {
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
                                    "input": "bam"
                                  }
                                },
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "prot_seq"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "rnaseq_sets_dirs"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "etp-local-reads",
            "label": "Align local RNA libraries and combine evidence",
            "doc": "Prepare /data/rna/sample1_1.fastq and sample1_2.fastq for a paired library plus sample2.fastq for an unpaired library, with no conflicting same-ID BAMs. Supply the same reference and protein database. Missing local IDs may trigger SRA retrieval; verify local discovery before running offline. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "rnaseq_sets_ids"
              },
              {
                "input": "rnaseq_sets_dirs"
              },
              {
                "input": "HISAT2_PATH"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "prot_seq"
              },
              {
                "input": "rnaseq_sets_ids"
              },
              {
                "input": "rnaseq_sets_dirs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare /data/rna/sample1_1.fastq and sample1_2.fastq for a paired library plus sample2.fastq for an unpaired library, with no conflicting same-ID BAMs. Supply the same reference and protein database. Missing local IDs may trigger SRA retrieval; verify local discovery before running offline. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_ids"
                    },
                    "value": "sample1,sample2"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_dirs"
                    },
                    "value": "/data/rna"
                  }
                ]
              },
              {
                "key": "option-HISAT2_PATH",
                "doc": "Use --HISAT2_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "prot_seq"
                    },
                    "value": "/data/proteins.fa"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_ids"
                    },
                    "value": "sample1,sample2"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_dirs"
                    },
                    "value": "/data/rna"
                  },
                  {
                    "ref": {
                      "input": "HISAT2_PATH"
                    },
                    "value": "/opt/ETP/tools"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-etp-local-reads",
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
                            },
                            {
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
                                    "input": "prot_seq"
                                  }
                                },
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "rnaseq_sets_ids"
                                  }
                                },
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "rnaseq_sets_dirs"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "et-local-reads",
            "label": "Annotate using local RNA FASTQ libraries",
            "doc": "Prepare the same paired sample1_1.fastq/sample1_2.fastq and unpaired sample2.fastq in /data/rna, with no conflicting ID.bam cache. Use the matching assembly and no protein evidence; this selects ET after RNA alignment. HISAT2, BAMTools and Samtools are needed. Missing local IDs can trigger SRA retrieval, so check discovery before offline execution. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "rnaseq_sets_ids"
              },
              {
                "input": "rnaseq_sets_dirs"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "rnaseq_sets_ids"
              },
              {
                "input": "rnaseq_sets_dirs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the same paired sample1_1.fastq/sample1_2.fastq and unpaired sample2.fastq in /data/rna, with no conflicting ID.bam cache. Use the matching assembly and no protein evidence; this selects ET after RNA alignment. HISAT2, BAMTools and Samtools are needed. Missing local IDs can trigger SRA retrieval, so check discovery before offline execution. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_ids"
                    },
                    "value": "sample1,sample2"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_dirs"
                    },
                    "value": "/data/rna"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-et-local-reads",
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
                            },
                            {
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
                                    "input": "rnaseq_sets_ids"
                                  }
                                },
                                {
                                  "op": "defined",
                                  "ref": {
                                    "input": "rnaseq_sets_dirs"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipAllTraining"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ES"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ET"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_EP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "skipGeneMark_ETP"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "geneMarkGtf"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "traingenes"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "gmetp_results_dir"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "AUGUSTUS_hints_preds"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "UTR"
                            },
                            "value": "on"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "addUTR"
                            },
                            "value": "on"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "esmode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "hints"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "prot_seq"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "resume-etp-directory",
            "label": "Resume an intact GeneMark-ETP run",
            "doc": "Prepare /data/previous/GeneMark-ETP with its original nested proteins.fa/nonhc and rnaseq/hints contents, genemark.gtf and training.gtf. Match the genome. Two loose GTF files are insufficient; inspect the recovered hints because helper child failures are not all propagated. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "gmetp_results_dir"
              },
              {
                "input": "skipGeneMark_ETP"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "gmetp_results_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare /data/previous/GeneMark-ETP with its original nested proteins.fa/nonhc and rnaseq/hints contents, genemark.gtf and training.gtf. Match the genome. Two loose GTF files are insufficient; inspect the recovered hints because helper child failures are not all propagated. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "gmetp_results_dir"
                    },
                    "value": "/data/previous/GeneMark-ETP"
                  }
                ]
              },
              {
                "key": "option-skipGeneMark_ETP",
                "doc": "Use --skipGeneMark-ETP for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "gmetp_results_dir"
                    },
                    "value": "/data/previous/GeneMark-ETP"
                  },
                  {
                    "ref": {
                      "input": "skipGeneMark_ETP"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume-etp-directory",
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
                        },
                        {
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
                                "input": "gmetp_results_dir"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "resume-etp-files",
            "label": "Resume from explicit ETP products",
            "doc": "Prepare genemark.gtf, training.gtf and the previous combined hintsfile.gff on the same genome. The hints must actually contain both RNA and protein support so ETP is inferred. IDs may be reassigned. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "traingenes"
              },
              {
                "input": "hints"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "traingenes"
              },
              {
                "input": "hints"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare genemark.gtf, training.gtf and the previous combined hintsfile.gff on the same genome. The hints must actually contain both RNA and protein support so ETP is inferred. IDs may be reassigned. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "geneMarkGtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "genemark.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "traingenes"
                    },
                    "value": {
                      "class": "File",
                      "location": "training.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": "/data/previous/hintsfile.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume-etp-files",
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
                        },
                        {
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
                                "input": "geneMarkGtf"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "traingenes"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "hints"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "resume-es",
            "label": "Resume after GeneMark-ES",
            "doc": "Prepare a compatible GeneMark-ES prediction GTF and a fresh species configuration for downstream training. No external evidence is introduced. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_ES"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_ES"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a compatible GeneMark-ES prediction GTF and a fresh species configuration for downstream training. No external evidence is introduced. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "geneMarkGtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "genemark.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "skipGeneMark_ES"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume-es",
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
                        },
                        {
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
                                "input": "geneMarkGtf"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "resume-et",
            "label": "Resume after GeneMark-ET",
            "doc": "Prepare a compatible RNA-supported GeneMark GTF and the matching BAM evidence. The GTF already implies legacy skipping; the explicit ET skip records the intended task. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_ET"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_ET"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a compatible RNA-supported GeneMark GTF and the matching BAM evidence. The GTF already implies legacy skipping; the explicit ET skip records the intended task. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "geneMarkGtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "genemark.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "skipGeneMark_ET"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume-et",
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
                        },
                        {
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
                                "input": "bam"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "geneMarkGtf"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "resume-ep",
            "label": "Resume after GeneMark-EP",
            "doc": "Prepare a compatible protein-supported GeneMark GTF and the corresponding src=P-only ProtHint hints. No fresh protein FASTA is supplied. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_EP"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "hints"
              },
              {
                "input": "geneMarkGtf"
              },
              {
                "input": "skipGeneMark_EP"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a compatible protein-supported GeneMark GTF and the corresponding src=P-only ProtHint hints. No fresh protein FASTA is supplied. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": "/data/prothint_augustus.gff"
                  },
                  {
                    "ref": {
                      "input": "geneMarkGtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "genemark.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "skipGeneMark_EP"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume-ep",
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
                        },
                        {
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
                                "input": "hints"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "geneMarkGtf"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "pretrained",
            "label": "Predict with existing parameters",
            "doc": "Prepare the complete config with species/example_species already trained and compatible with this assembly context. Supply matching RNA intron hints. skipAllTraining implies useexisting but still generates or processes evidence and writes prediction outputs. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "skipAllTraining"
              },
              {
                "input": "hints"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "skipAllTraining"
              },
              {
                "input": "hints"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the complete config with species/example_species already trained and compatible with this assembly context. Supply matching RNA intron hints. skipAllTraining implies useexisting but still generates or processes evidence and writes prediction outputs. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "skipAllTraining"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": "/data/rna-hints.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pretrained",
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
                        },
                        {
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
                                "input": "species"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "skipAllTraining"
                              },
                              "value": true
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "hints"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "evaluate",
            "label": "Evaluate the new annotation",
            "doc": "Prepare the reference GTF and a pseudogene GFF3 on this assembly. Use an actual empty pseudogene file if none should be excluded; omission shifts the native evaluator arguments. This example performs ES annotation before comparison; evaluation records go to the run logs/results. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              },
              {
                "input": "eval"
              },
              {
                "input": "eval_pseudo"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "esmode"
              },
              {
                "input": "eval"
              },
              {
                "input": "eval_pseudo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the reference GTF and a pseudogene GFF3 on this assembly. Use an actual empty pseudogene file if none should be excluded; omission shifts the native evaluator arguments. This example performs ES annotation before comparison; evaluation records go to the run logs/results. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "esmode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "eval"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "eval_pseudo"
                    },
                    "value": {
                      "class": "File",
                      "location": "pseudogenes.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-evaluate",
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
                        },
                        {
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
                                "input": "eval"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "eval_pseudo"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "browser-hub",
            "label": "Annotate and create local browser tracks",
            "doc": "Prepare matching RNA BAM evidence and working MakeHub/conversion tools. Before running offline, also prepare bigGenePred.as and cytoBand.as under braker-run/tmp-hub_example_species/ for this example; both are absent from the fixed helper directory, and a case-mismatched key makes the helper seek both even with the -P passed by BRAKER. Missing schemas trigger HTTP retrieval. Adjust the directory if the actual species name changes. The email becomes hub metadata; inspect the local hub_... directory. No upload or publication is implied, and this generation path has not been executed here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "makehub"
              },
              {
                "input": "email"
              },
              {
                "input": "MAKEHUB_PATH"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "makehub"
              },
              {
                "input": "email"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare matching RNA BAM evidence and working MakeHub/conversion tools. Before running offline, also prepare bigGenePred.as and cytoBand.as under braker-run/tmp-hub_example_species/ for this example; both are absent from the fixed helper directory, and a case-mismatched key makes the helper seek both even with the -P passed by BRAKER. Missing schemas trigger HTTP retrieval. Adjust the directory if the actual species name changes. The email becomes hub metadata; inspect the local hub_... directory. No upload or publication is implied, and this generation path has not been executed here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "makehub"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "email"
                    },
                    "value": "maintainer@example.org"
                  }
                ]
              },
              {
                "key": "option-MAKEHUB_PATH",
                "doc": "Use --MAKEHUB_PATH for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "makehub"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "email"
                    },
                    "value": "maintainer@example.org"
                  },
                  {
                    "ref": {
                      "input": "MAKEHUB_PATH"
                    },
                    "value": "/opt/MakeHub"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-browser-hub",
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
                        },
                        {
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
                                "input": "bam"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "makehub"
                              },
                              "value": true
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "email"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "additional-ab-initio",
            "label": "Compare hinted and unhinted predictions",
            "doc": "Prepare RNA BAM evidence for ET annotation and request a separate AUGUSTUS ab initio gene set alongside the hinted set. Both the positive and explicit negative spellings define the native state and enable this branch; omit both to avoid requesting it. The additional files do not themselves establish training accuracy. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_ab_initio"
              },
              {
                "input": "neg_AUGUSTUS_ab_initio"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_ab_initio"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare RNA BAM evidence for ET annotation and request a separate AUGUSTUS ab initio gene set alongside the hinted set. Both the positive and explicit negative spellings define the native state and enable this branch; omit both to avoid requesting it. The additional files do not themselves establish training accuracy. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_ab_initio"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "option-neg_AUGUSTUS_ab_initio",
                "doc": "Use --noAUGUSTUS_ab_initio for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "example_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "neg_AUGUSTUS_ab_initio"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-additional-ab-initio",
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
                            },
                            {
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
                                    "input": "bam"
                                  }
                                }
                              ]
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "checkSoftware"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "AUGUSTUS_ab_initio"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "neg_AUGUSTUS_ab_initio"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "software-paths",
            "label": "Check early tool configuration",
            "doc": "No scientific input is required. Use the dedicated software-check directory and private config copy. This may write directories or config before stopping; it does not execute check_upfront or full input checks. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "checkSoftware"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "SRATOOLS_PATH"
              },
              {
                "input": "rnaseq_sets_ids"
              }
            ],
            "common": [
              {
                "input": "checkSoftware"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No scientific input is required. Use the dedicated software-check directory and private config copy. This may write directories or config before stopping; it does not execute check_upfront or full input checks. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "checkSoftware"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "software-check"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  }
                ]
              },
              {
                "key": "option-SRATOOLS_PATH",
                "doc": "Use --SRATOOLS_PATH for the behavior described by that field; prepare its additional named resources before this task. Use a fresh dedicated work directory with no locally cached SRR1111 data so that SRA-tool discovery is exercised. checkSoftware exits before downloading that ID; this is only an early configuration check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "checkSoftware"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "software-check"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "SRATOOLS_PATH"
                    },
                    "value": "/opt/ETP/tools"
                  },
                  {
                    "ref": {
                      "input": "rnaseq_sets_ids"
                    },
                    "value": "SRR1111"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-software-paths",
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
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "checkSoftware"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "utr-training",
            "label": "Inspect the legacy UTR training call",
            "doc": "For expert review only: prepare compatible existing predictions and species parameters, softmasked genome, RNA BAM, GUSHR and Java 1.8 both in the specified directory and runtime PATH. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "UTR"
              },
              {
                "input": "splice_sites"
              },
              {
                "input": "stranded"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "UTR"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For expert review only: prepare compatible existing predictions and species parameters, softmasked genome, RNA BAM, GUSHR and Java 1.8 both in the specified directory and runtime PATH. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "existing_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_hints_preds"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.hints.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "JAVA_PATH"
                    },
                    "value": "/data/tools/java8/bin"
                  },
                  {
                    "ref": {
                      "input": "GUSHR_PATH"
                    },
                    "value": "/data/tools/gushr"
                  },
                  {
                    "ref": {
                      "input": "UTR"
                    },
                    "value": "on"
                  }
                ]
              },
              {
                "key": "option-splice_sites",
                "doc": "Use --splice_sites for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "existing_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_hints_preds"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.hints.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "JAVA_PATH"
                    },
                    "value": "/data/tools/java8/bin"
                  },
                  {
                    "ref": {
                      "input": "GUSHR_PATH"
                    },
                    "value": "/data/tools/gushr"
                  },
                  {
                    "ref": {
                      "input": "UTR"
                    },
                    "value": "on"
                  },
                  {
                    "ref": {
                      "input": "splice_sites"
                    },
                    "value": "GTAG"
                  }
                ]
              },
              {
                "key": "option-stranded",
                "doc": "Use --stranded for the behavior described by that field; prepare its additional named resources before this task.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "existing_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam,/data/rna2.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_hints_preds"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.hints.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "JAVA_PATH"
                    },
                    "value": "/data/tools/java8/bin"
                  },
                  {
                    "ref": {
                      "input": "GUSHR_PATH"
                    },
                    "value": "/data/tools/gushr"
                  },
                  {
                    "ref": {
                      "input": "UTR"
                    },
                    "value": "on"
                  },
                  {
                    "ref": {
                      "input": "stranded"
                    },
                    "value": "+,-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-utr-training",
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
                        },
                        {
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
                                "input": "species"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "useexisting"
                              },
                              "value": true
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "bam"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "AUGUSTUS_hints_preds"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "UTR"
                              },
                              "value": "on"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "add-utr",
            "label": "Add UTRs to supplied predictions without training",
            "doc": "For expert review only: prepare existing predictions, matching species parameters, RNA coverage and compatible tools. This external-prediction path explicitly sets skipAllTraining: without it the source also enters train_utr, can modify species parameters and can fail for insufficient training loci before adding UTRs. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "addUTR"
              },
              {
                "input": "skipAllTraining"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "addUTR"
              },
              {
                "input": "skipAllTraining"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For expert review only: prepare existing predictions, matching species parameters, RNA coverage and compatible tools. This external-prediction path explicitly sets skipAllTraining: without it the source also enters train_utr, can modify species parameters and can fail for insufficient training loci before adding UTRs. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here. Leave stdin unused. The complete example explicitly names a dedicated work directory and private config for clarity; these remain optional when the runtime supplies the appropriate defaults. The rules identify this task's required values, including species only for tasks that select an existing trained set. Results and writes are described by the run-files and configuration result cards.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "existing_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_hints_preds"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.hints.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "JAVA_PATH"
                    },
                    "value": "/data/tools/java8/bin"
                  },
                  {
                    "ref": {
                      "input": "GUSHR_PATH"
                    },
                    "value": "/data/tools/gushr"
                  },
                  {
                    "ref": {
                      "input": "addUTR"
                    },
                    "value": "on"
                  },
                  {
                    "ref": {
                      "input": "skipAllTraining"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-add-utr",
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
                        },
                        {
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
                                "input": "species"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "skipAllTraining"
                              },
                              "value": true
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "bam"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "AUGUSTUS_hints_preds"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "addUTR"
                              },
                              "value": "on"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "checkSoftware"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep stderr together with braker.log and per-tool logs. An early path check or a successful child exit is not proof that all prediction products are valid.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "run-files",
            "label": "Prediction files and run directory",
            "doc": "Without workingdir use ./braker; with it write directly there. braker.gtf is the final merged gene set: TSEBRA-combined in ETP, a union in other modes. ES union can trade specificity for sensitivity and is not necessarily the preferred annotation. braker.aa and braker.codingseq contain FASTA protein/coding sequences; the final merge still calls sequence conversion even when skipGetAnnoFromFasta is set. gff3 adds braker.gff3. UTR-enabled products use braker_utr.gtf, braker_utr.aa and braker_utr.codingseq; their additional GFF3 is braker_utr.gff3. Retrieve the mode-appropriate files. GeneMark-E* and AUGUSTUS products, hintsfile.gff, logs and mode-dependent intermediates also occur. BUSCO-guided selection can create braker_original/ and bbc/; makehub creates a hub_... directory. A limited checkSoftware task stops before those prediction products. Existing intermediates may be reused or overwritten; normal cleanup removes intermediates and even nocleanup does not prevent recursive empty-file cleanup. Use a dedicated persistent mounted destination or retrieve the entire run directory separately. This CWL draft only collects stdout.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "configuration",
            "label": "Species configuration changes",
            "doc": "Use a private writable copy of the complete AUGUSTUS config tree; species/ must be writable. Training can change parameters. A read-only tree can trigger copying to runtime HOME/.augustus and chmod of its species directory. useexisting can overwrite a named parameter set if training still occurs. checkSoftware can create its working directory or copy/chmod the config before it exits. Use isolated writable directories; no real installation or published App source is modified by these catalog tests.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The ordinary main form binds scalar native options and explicit negations. Repeated splice_sites is described separately in braker-pattern-list. Source-content-dependent modes, filesystem validity and external resources still require checking. UTR scenarios deliberately use explicit BAM input."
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
      "id": "#braker-pattern-list",
      "class": "CommandLineTool",
      "label": "Supply explicit development splice-pattern occurrences",
      "doc": "Use this limited form to supply several distinct --splice_sites occurrences to the same braker.pl program during the legacy existing-prediction UTR task. The parsed array is not consumed downstream in this release, so no changed gene model is promised. The array is deliberately required for this selected form; use braker for ordinary calls. This avoids the reference runner inline-record/nullable-union failure without altering the Core profile. The published taf-braker3 wrapper dispatches this explicit braker.pl command inside the fixed linux/amd64 container. Choose genome-only ES, RNA-supported ET, protein-supported EP, combined ETP, or a documented resume path. Inputs refer to a single consistent assembly. Hints content, not just filenames, determines evidence modes. Prepare scientifically appropriate input data and a private writable AUGUSTUS configuration. Text paths outside the image need suitable runtime mounts; image-owned /opt and /usr tool paths do not need host mounts. CWL File inputs require both staging and source locations to be accessible inside the wrapper container. The pipeline interpolates downstream shell text: use simple paths and identifiers without whitespace, commas or shell metacharacters. These are complete illustrative calls with separately described resource prerequisites, not claims of full pipeline execution. Query/parser, isolated source expressions and three real checkSoftware early-exit controls have run in the pinned amd64 image; training and gene prediction have not.",
      "baseCommand": [
        "taf-braker3",
        "braker.pl"
      ],
      "inputs": [
        {
          "id": "AUGUSTUS_CONFIG_PATH",
          "label": "AUGUSTUS configuration",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--AUGUSTUS_CONFIG_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing the complete AUGUSTUS configuration tree.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. Use a private writable copy of the complete AUGUSTUS config tree; species/ must be writable. Training can change parameters. A read-only tree can trigger copying to runtime HOME/.augustus and chmod of its species directory.\nExample: Use \"/data/augustus-config\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_CONFIG_PATH"
          }
        },
        {
          "id": "JAVA_PATH",
          "label": "Java interpreter directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--JAVA_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing java.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The UTR version check calls java from PATH and requires 1.8; setting only this directory cannot correct an incompatible PATH. The example requires prepared Java 8. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"/data/tools/java8/bin\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--JAVA_PATH"
          }
        },
        {
          "id": "GUSHR_PATH",
          "label": "GUSHR script directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--GUSHR_PATH",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the runtime directory containing gushr.py.\nValue: An existing directory, not a path to the executable itself.\nIf omitted: Try the same-named runtime environment variable, then the source-defined PATH or fallback locations as applicable to this tool.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. The command-line value has priority when usable. The example requires an externally prepared compatible GUSHR installation. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"/data/tools/gushr\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GUSHR_PATH"
          }
        },
        {
          "id": "bam",
          "label": "RNA alignment files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Generate intron evidence from RNA-seq alignments and supply alignments to GeneMark-ETP.\nValue: Existing BAM paths. One text value containing comma-separated names, without spaces, empty items or quoting. Native splitting is on comma or whitespace, not CSV; quotes do not protect a name.\nIf omitted: Use another RNA evidence source, or select a mode without RNA evidence.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. For ETP, spliced alignments need XS strand tags (for example HISAT2 --dta). When stranded is set, its item order and count must match this list.\nExample: Use \"/data/rna1.bam,/data/rna2.bam\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam"
          }
        },
        {
          "id": "AUGUSTUS_hints_preds",
          "label": "Existing AUGUSTUS predictions for UTR work",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 31,
            "prefix": "--AUGUSTUS_hints_preds",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use existing hints-based predictions as the starting point for UTR-only work.\nValue: An augustus.hints.gtf from the same assembly and species parameters.\nIf omitted: Run the usual AUGUSTUS training/prediction path.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. Requires BAM evidence; the intended use supplies no separate hints file. The source exclusion check uses a not-yet-set hintsfile scalar, so it does not reliably reject a supplied hints list. It skips GeneMark and optimization and activates UTR unless addUTR=on. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"augustus.hints.gtf\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--AUGUSTUS_hints_preds"
          }
        },
        {
          "id": "genome",
          "label": "Genome assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 32,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the genomic sequence on which all predictions and evidence coordinates are based.\nValue: One repeat-softmasked DNA FASTA file with short unique sequence identifiers.\nIf omitted: Required for analysis; help, version and the limited checkSoftware path do not require it.\nConditions: The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. BAM headers, hints and reused predictions must refer to this assembly.\nExample: Use \"genome.fa\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome"
          }
        },
        {
          "id": "species",
          "label": "AUGUSTUS parameter-set name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--species",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the trained or reused AUGUSTUS species configuration.\nValue: A unique name in the selected config/species tree.\nIf omitted: Choose the first available Sp_<number> name.\nConditions: Whitespace is converted to underscores; a reserved word triggers a warning and substitution with an available Sp_<number>, rather than immediate rejection. Use a new simple name for training. Existing parameters require useexisting or skipAllTraining and may be overwritten if training still runs.\nExample: Use \"example_species\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--species"
          }
        },
        {
          "id": "useexisting",
          "label": "Permit existing species parameters",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--useexisting"
          },
          "doc": "Purpose: Allow reuse of a named existing AUGUSTUS parameter set.\nValue: A switch taking no value; true emits it, false or omission does not.\nIf omitted: Require a new parameter-set name when training.\nConditions: Training can overwrite those parameters. Use a private writable config copy; combine with skipAllTraining only when no retraining is intended.\nExample: Enable --useexisting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--useexisting"
          }
        },
        {
          "id": "UTR",
          "label": "Train and predict UTRs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--UTR",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Enable RNA-coverage-based UTR training/prediction, or explicitly disable it.\nValue: The literal on or off.\nIf omitted: Use off, unless AUGUSTUS_hints_preds activates UTR training.\nConditions: on requires softmasking and BAM data and is exclusive with addUTR=on. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use \"off\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--UTR"
          }
        },
        {
          "id": "workingdir",
          "label": "Dedicated analysis directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 53,
            "prefix": "--workingdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory that stores results, logs and intermediates.\nValue: A new or dedicated writable directory, with a writable existing parent.\nIf omitted: Create and use braker/ below the invocation directory.\nConditions: The path must be visible inside the runtime. Text paths are not staged by CWL. Resources outside the image need an explicit suitable mount; image-owned /opt and /usr paths already exist and must not be hidden by an empty host mount. The pipeline builds downstream shell commands. Use paths and identifiers without whitespace, commas or shell metacharacters, including resolved staging paths. An explicit path is used directly, without another braker subdirectory. Ordinary empty files below the run root may be recursively deleted even with nocleanup. Do not use a shared data directory.\nExample: Use \"braker-run\" with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--workingdir"
          }
        },
        {
          "id": "splice_sites",
          "label": "Development splice-pattern list",
          "type": {
            "type": "array",
            "items": {
              "type": "record",
              "fields": [
                {
                  "name": "pattern",
                  "label": "One canonical splice pattern",
                  "type": {
                    "type": "enum",
                    "symbols": [
                      "AAAA",
                      "AAAC",
                      "AAAG",
                      "AAAT",
                      "AACA",
                      "AACC",
                      "AACG",
                      "AACT",
                      "AAGA",
                      "AAGC",
                      "AAGG",
                      "AAGT",
                      "AATA",
                      "AATC",
                      "AATG",
                      "AATT",
                      "ACAA",
                      "ACAC",
                      "ACAG",
                      "ACAT",
                      "ACCA",
                      "ACCC",
                      "ACCG",
                      "ACCT",
                      "ACGA",
                      "ACGC",
                      "ACGG",
                      "ACGT",
                      "ACTA",
                      "ACTC",
                      "ACTG",
                      "ACTT",
                      "AGAA",
                      "AGAC",
                      "AGAG",
                      "AGAT",
                      "AGCA",
                      "AGCC",
                      "AGCG",
                      "AGCT",
                      "AGGA",
                      "AGGC",
                      "AGGG",
                      "AGGT",
                      "AGTA",
                      "AGTC",
                      "AGTG",
                      "AGTT",
                      "ATAA",
                      "ATAC",
                      "ATAG",
                      "ATAT",
                      "ATCA",
                      "ATCC",
                      "ATCG",
                      "ATCT",
                      "ATGA",
                      "ATGC",
                      "ATGG",
                      "ATGT",
                      "ATTA",
                      "ATTC",
                      "ATTG",
                      "ATTT",
                      "CAAA",
                      "CAAC",
                      "CAAG",
                      "CAAT",
                      "CACA",
                      "CACC",
                      "CACG",
                      "CACT",
                      "CAGA",
                      "CAGC",
                      "CAGG",
                      "CAGT",
                      "CATA",
                      "CATC",
                      "CATG",
                      "CATT",
                      "CCAA",
                      "CCAC",
                      "CCAG",
                      "CCAT",
                      "CCCA",
                      "CCCC",
                      "CCCG",
                      "CCCT",
                      "CCGA",
                      "CCGC",
                      "CCGG",
                      "CCGT",
                      "CCTA",
                      "CCTC",
                      "CCTG",
                      "CCTT",
                      "CGAA",
                      "CGAC",
                      "CGAG",
                      "CGAT",
                      "CGCA",
                      "CGCC",
                      "CGCG",
                      "CGCT",
                      "CGGA",
                      "CGGC",
                      "CGGG",
                      "CGGT",
                      "CGTA",
                      "CGTC",
                      "CGTG",
                      "CGTT",
                      "CTAA",
                      "CTAC",
                      "CTAG",
                      "CTAT",
                      "CTCA",
                      "CTCC",
                      "CTCG",
                      "CTCT",
                      "CTGA",
                      "CTGC",
                      "CTGG",
                      "CTGT",
                      "CTTA",
                      "CTTC",
                      "CTTG",
                      "CTTT",
                      "GAAA",
                      "GAAC",
                      "GAAG",
                      "GAAT",
                      "GACA",
                      "GACC",
                      "GACG",
                      "GACT",
                      "GAGA",
                      "GAGC",
                      "GAGG",
                      "GAGT",
                      "GATA",
                      "GATC",
                      "GATG",
                      "GATT",
                      "GCAA",
                      "GCAC",
                      "GCAG",
                      "GCAT",
                      "GCCA",
                      "GCCC",
                      "GCCG",
                      "GCCT",
                      "GCGA",
                      "GCGC",
                      "GCGG",
                      "GCGT",
                      "GCTA",
                      "GCTC",
                      "GCTG",
                      "GCTT",
                      "GGAA",
                      "GGAC",
                      "GGAG",
                      "GGAT",
                      "GGCA",
                      "GGCC",
                      "GGCG",
                      "GGCT",
                      "GGGA",
                      "GGGC",
                      "GGGG",
                      "GGGT",
                      "GGTA",
                      "GGTC",
                      "GGTG",
                      "GGTT",
                      "GTAA",
                      "GTAC",
                      "GTAG",
                      "GTAT",
                      "GTCA",
                      "GTCC",
                      "GTCG",
                      "GTCT",
                      "GTGA",
                      "GTGC",
                      "GTGG",
                      "GTGT",
                      "GTTA",
                      "GTTC",
                      "GTTG",
                      "GTTT",
                      "TAAA",
                      "TAAC",
                      "TAAG",
                      "TAAT",
                      "TACA",
                      "TACC",
                      "TACG",
                      "TACT",
                      "TAGA",
                      "TAGC",
                      "TAGG",
                      "TAGT",
                      "TATA",
                      "TATC",
                      "TATG",
                      "TATT",
                      "TCAA",
                      "TCAC",
                      "TCAG",
                      "TCAT",
                      "TCCA",
                      "TCCC",
                      "TCCG",
                      "TCCT",
                      "TCGA",
                      "TCGC",
                      "TCGG",
                      "TCGT",
                      "TCTA",
                      "TCTC",
                      "TCTG",
                      "TCTT",
                      "TGAA",
                      "TGAC",
                      "TGAG",
                      "TGAT",
                      "TGCA",
                      "TGCC",
                      "TGCG",
                      "TGCT",
                      "TGGA",
                      "TGGC",
                      "TGGG",
                      "TGGT",
                      "TGTA",
                      "TGTC",
                      "TGTG",
                      "TGTT",
                      "TTAA",
                      "TTAC",
                      "TTAG",
                      "TTAT",
                      "TTCA",
                      "TTCC",
                      "TTCG",
                      "TTCT",
                      "TTGA",
                      "TTGC",
                      "TTGG",
                      "TTGT",
                      "TTTA",
                      "TTTC",
                      "TTTG",
                      "TTTT"
                    ]
                  },
                  "inputBinding": {
                    "prefix": "--splice_sites",
                    "position": 69
                  },
                  "doc": "Purpose: Provide one development pattern for the native UTR validation branch; the resulting array has no downstream consumer in this release.\nValue: Four uppercase DNA bases; each array item emits its own flag and one value.\nIf omitted: Each supplied object requires a pattern; omit the whole list to use the native GTAG assignment.\nConditions: No shell encoding is needed for this finite A/C/G/T alphabet. Do not pass a comma-list as one pattern.\nExample: {\"pattern\":\"GTAG\"} followed by {\"pattern\":\"ATAC\"} emits the two distinct native occurrences."
                }
              ]
            }
          },
          "taffish:inputRole": "value",
          "doc": "Purpose: Provide the development patterns that this release parses and validates when UTR is on.\nValue: An ordered array of objects, each with one pattern field containing four uppercase A/C/G/T bases. Each object emits a separate --splice_sites value.\nIf omitted: This explicit-list form requires the array. Use the ordinary braker entry when no list or one pattern is intended.\nConditions: The populated native splice array is never read or forwarded, so this does not change training examples or predictions in this fixed release. The native help comma-list spelling fails its character check. Lowercase is normalized natively; these forms use canonical uppercase four-base values. The implementation also admits some shorter strings, which are outside this documented pattern form. The bundled help explicitly discourages this development mode, especially inside containers. It requires compatible GUSHR and Java 1.8; it has not been run here.\nExample: Use [{\"pattern\": \"GTAG\"}, {\"pattern\": \"ATAC\"}] with the resources and conditions described above.",
          "taffish:cli": {
            "origin": "local",
            "long": "--splice_sites"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report.",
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
          "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Keep stderr together with braker.log and per-tool logs. An early path check or a successful child exit is not proof that all prediction products are valid."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This intentionally narrow repeated-list form covers the existing-prediction UTR task only. Other native parameters and tasks are documented by braker."
        ],
        "missingOutputs": [
          "Only capture.stdout is collected. Retrieve the dedicated run directory and any configuration changes separately; no prediction or training product has been validated by this partial authoring checkpoint."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl"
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
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "UTR"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "splice_sites"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "explicit-pattern-list",
            "label": "Pass a list of development patterns",
            "doc": "Prepare the same existing-prediction UTR inputs and tools described by the ordinary entry. Supply at least one canonical four-base pattern as a separate array object. This example passes GTAG then ATAC; the native parser validates these values when UTR is on but never consumes the populated array in training/prediction. Leave stdin unused. The UTR path is discouraged by the bundled help and has not been run here.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "UTR"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "splice_sites"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "species"
              },
              {
                "input": "workingdir"
              },
              {
                "input": "AUGUSTUS_CONFIG_PATH"
              },
              {
                "input": "useexisting"
              },
              {
                "input": "bam"
              },
              {
                "input": "AUGUSTUS_hints_preds"
              },
              {
                "input": "JAVA_PATH"
              },
              {
                "input": "GUSHR_PATH"
              },
              {
                "input": "UTR"
              },
              {
                "input": "splice_sites"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare the same existing-prediction UTR inputs and tools described by the ordinary entry. Supply at least one canonical four-base pattern as a separate array object. This example passes GTAG then ATAC; the native parser validates these values when UTR is on but never consumes the populated array in training/prediction. Leave stdin unused. The UTR path is discouraged by the bundled help and has not been run here.",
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
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "existing_species"
                  },
                  {
                    "ref": {
                      "input": "workingdir"
                    },
                    "value": "braker-run"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_CONFIG_PATH"
                    },
                    "value": "/data/augustus-config"
                  },
                  {
                    "ref": {
                      "input": "useexisting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": "/data/rna1.bam"
                  },
                  {
                    "ref": {
                      "input": "AUGUSTUS_hints_preds"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.hints.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "JAVA_PATH"
                    },
                    "value": "/data/tools/java8/bin"
                  },
                  {
                    "ref": {
                      "input": "GUSHR_PATH"
                    },
                    "value": "/data/tools/gushr"
                  },
                  {
                    "ref": {
                      "input": "UTR"
                    },
                    "value": "on"
                  },
                  {
                    "ref": {
                      "input": "splice_sites"
                    },
                    "value": [
                      {
                        "pattern": "GTAG"
                      },
                      {
                        "pattern": "ATAC"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-explicit-pattern-list",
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
                        "input": "species"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "AUGUSTUS_hints_preds"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "splice_sites"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "UTR"
                      },
                      "value": "on"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "useexisting"
                      },
                      "value": true
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "splice_sites"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "This selected UTR form needs the same assembly, existing parameters, predictions and explicit BAM data, plus a nonempty pattern list. Tool paths and the dedicated working directory remain optional when prepared through the runtime.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-files",
              "configuration"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help/version and some progress or warnings go to stdout; CWL captures it as capture.stdout. Gene predictions are named files, not the stdout report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Keep stderr together with braker.log and per-tool logs. An early path check or a successful child exit is not proof that all prediction products are valid.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "run-files",
            "label": "Prediction files and run directory",
            "doc": "Without workingdir use ./braker; with it write directly there. braker.gtf is the final merged gene set: TSEBRA-combined in ETP, a union in other modes. ES union can trade specificity for sensitivity and is not necessarily the preferred annotation. braker.aa and braker.codingseq contain FASTA protein/coding sequences; the final merge still calls sequence conversion even when skipGetAnnoFromFasta is set. gff3 adds braker.gff3. UTR-enabled products use braker_utr.gtf, braker_utr.aa and braker_utr.codingseq; their additional GFF3 is braker_utr.gff3. Retrieve the mode-appropriate files. GeneMark-E* and AUGUSTUS products, hintsfile.gff, logs and mode-dependent intermediates also occur. BUSCO-guided selection can create braker_original/ and bbc/; makehub creates a hub_... directory. A limited checkSoftware task stops before those prediction products. Existing intermediates may be reused or overwritten; normal cleanup removes intermediates and even nocleanup does not prevent recursive empty-file cleanup. Use a dedicated persistent mounted destination or retrieve the entire run directory separately. This CWL draft only collects stdout.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          },
          {
            "key": "configuration",
            "label": "Species configuration changes",
            "doc": "Use a private writable copy of the complete AUGUSTUS config tree; species/ must be writable. Training can change parameters. A read-only tree can trigger copying to runtime HOME/.augustus and chmod of its species directory. useexisting can overwrite a named parameter set if training still occurs. checkSoftware can create its working directory or copy/chmod the config before it exits. Use isolated writable directories; no real installation or published App source is modified by these catalog tests.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/README.md",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/native-query-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Every selected leaf has a verified native binding. Core draft complete-binding coverage requires a top-level binding while record-array parents cannot declare one, so this coverage remains partial. Other native options are available in the ordinary braker entry."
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
      "id": "#cleanup",
      "class": "CommandLineTool",
      "label": "Clean a completed BRAKER run",
      "doc": "Remove named intermediates and reorganize prediction files in an existing disposable BRAKER run directory. This is an in-place operation.",
      "baseCommand": [
        "taf-braker3",
        "braker_cleanup.pl"
      ],
      "inputs": [
        {
          "id": "wdir",
          "label": "Writable BRAKER run directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--wdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the existing directory to clean in place.\nValue: A backend-visible writable pathname.\nIf omitted: The script prints a missing-directory diagnostic.\nConditions: Pass the exact directory of a disposable copy. When the named path is absent the script can fall back to its parent, recursively remove selected directories and move files.\nExample: Use \"/work/disposable-braker\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--wdir"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "Messages list some paths removed or moved; help and missing-directory messages also use stdout.",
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
          "doc": "Messages list some paths removed or moved; help and missing-directory messages also use stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check the final exit status and the directory itself. Cleanup is not a dry run."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl"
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
                "input": "wdir"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "clean",
            "label": "Clean a disposable completed run",
            "doc": "Give the verified existing path of a disposable writable BRAKER run. Inspect the same directory after cleanup.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "wdir"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "wdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the verified existing path of a disposable writable BRAKER run. Inspect the same directory after cleanup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "wdir"
                    },
                    "value": "/work/disposable-braker"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-clean",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "wdir"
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
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "wdir"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Messages list some paths removed or moved; help and missing-directory messages also use stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check the final exit status and the directory itself. Cleanup is not a dry run.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "changes",
            "label": "Changes inside the named run directory",
            "doc": "Inspect --wdir itself for remaining annotation files, moved outputs and deleted intermediates. No rollback or separate cleaned copy is produced.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/braker_cleanup.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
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
      "id": "#compare-intervals",
      "class": "CommandLineTool",
      "label": "Compare exact annotation intervals",
      "doc": "Compare two or three GFF-like annotation sets on the same coordinate system. By default compare CDS coordinates, strand and phase. The fixed BRAKER manual uses this utility to compare result files. Running it without arguments prints usage and exits with status 1.",
      "baseCommand": [
        "taf-braker3",
        "compare_intervals_exact.pl"
      ],
      "inputs": [
        {
          "id": "f1",
          "label": "Reference annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--f1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the reference set for exact comparison.\nValue: A readable annotation with GFF-like coordinates on the same assembly.\nIf omitted: A comparison cannot run without this file.\nConditions: Gene and transcript modes use GTF identifiers. The program rejects three-way gene-level comparisons.\nExample: Use \"reference.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--f1"
          }
        },
        {
          "id": "f2",
          "label": "Second annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--f2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the comparison set for exact comparison.\nValue: A readable annotation with GFF-like coordinates on the same assembly.\nIf omitted: A comparison cannot run without this file.\nConditions: Gene and transcript modes use GTF identifiers. The program rejects three-way gene-level comparisons.\nExample: Use \"prediction.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--f2"
          }
        },
        {
          "id": "f3",
          "label": "Third annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--f3",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the third comparison set for exact comparison.\nValue: A readable annotation with GFF-like coordinates on the same assembly.\nIf omitted: Use the two-set comparison.\nConditions: Gene and transcript modes use GTF identifiers. The program rejects three-way gene-level comparisons.\nExample: Use \"third.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--f3"
          }
        },
        {
          "id": "feature",
          "label": "Comparison feature",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "cds",
                "introns",
                "don",
                "acc",
                "starts",
                "stops",
                "exon",
                "single",
                "initial",
                "internal",
                "terminal",
                "gene",
                "multiGene",
                "singleGene",
                "trans"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--",
            "separate": false
          },
          "doc": "Purpose: Select one feature class or structural comparison level.\nValue: Exactly one switch: --cds for coding segments, --introns for intron records, --don for donor sites, --acc for acceptor sites, --starts for start codons, --stops for stop codons, --exon for exon records, --single for single CDS, --initial for initial CDS, --internal for internal CDS, --terminal for terminal CDS, --gene for genes with a matching transcript, --multiGene for multi-CDS genes, --singleGene for single-CDS genes, --trans for transcript CDS structures.\nIf omitted: The script compares CDS records.\nConditions: The single/initial/internal/terminal choices depend on CDS class labels. Gene modes support two files only.\nExample: Use \"introns\"."
        },
        {
          "id": "pseudo",
          "label": "Pseudogene annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--pseudo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Exclude pseudogene-overlapping regions in sets 2 and 3 after exempting pseudogene intervals that overlap set 1.\nValue: A coordinate-matched GFF-like file.\nIf omitted: Apply no pseudogene annotations filter.\nConditions: Use the same assembly and sequence names as the annotations.\nExample: Use \"pseudo.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--pseudo"
          }
        },
        {
          "id": "masked",
          "label": "Mask annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--masked",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Exclude comparison intervals overlapping qualifying mask records.\nValue: A coordinate-matched GFF-like file.\nIf omitted: Apply no mask annotations filter.\nConditions: Use the same assembly and sequence names as the annotations.\nExample: Use \"masked.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--masked"
          }
        },
        {
          "id": "min_mask",
          "label": "Minimum mask length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--min_mask"
          },
          "doc": "Purpose: Set the minimum mask interval length to retain.\nValue: An integer in bases.\nIf omitted: The script uses 1000 bases.\nConditions: Applies to the --masked input.\nExample: Use 1000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_mask"
          }
        },
        {
          "id": "no_phase",
          "label": "Ignore feature phase",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--no_phase"
          },
          "doc": "Purpose: Remove phase from the comparison keys.\nValue: A switch without an argument.\nIf omitted: Keep phase in comparisons that use it.\nConditions: Useful when phase differences should not distinguish otherwise identical intervals.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_phase"
          }
        },
        {
          "id": "out",
          "label": "Selected-record file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 18,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a selected membership class to a separate file.\nValue: A writable output pathname.\nIf omitted: Print the summary without a selected-record file.\nConditions: Choose a fresh file distinct from every input. The native guard checks the first input twice and does not protect the second. Each class write truncates this file, so select one class per invocation.\nExample: Use \"selected.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "unique1",
          "label": "Select only set 1",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--unique1"
          },
          "doc": "Purpose: Write records belonging to only set 1.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unique1"
          }
        },
        {
          "id": "unique2",
          "label": "Select only set 2",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--unique2"
          },
          "doc": "Purpose: Write records belonging to only set 2.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unique2"
          }
        },
        {
          "id": "shared12",
          "label": "Select sets 1 and 2, excluding set 3 if present",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--shared12"
          },
          "doc": "Purpose: Write records belonging to sets 1 and 2, excluding set 3 if present.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shared12"
          }
        },
        {
          "id": "unique3",
          "label": "Select only set 3",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--unique3"
          },
          "doc": "Purpose: Write records belonging to only set 3.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unique3"
          }
        },
        {
          "id": "shared13",
          "label": "Select sets 1 and 3 only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--shared13"
          },
          "doc": "Purpose: Write records belonging to sets 1 and 3 only.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shared13"
          }
        },
        {
          "id": "shared23",
          "label": "Select sets 2 and 3 only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--shared23"
          },
          "doc": "Purpose: Write records belonging to sets 2 and 3 only.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shared23"
          }
        },
        {
          "id": "shared123",
          "label": "Select all three sets",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--shared123"
          },
          "doc": "Purpose: Write records belonging to all three sets.\nValue: A switch without an argument.\nIf omitted: Do not request this class.\nConditions: Use --out and select one class per output file. Classes involving the third set require --f3.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shared123"
          }
        },
        {
          "id": "original",
          "label": "Original record source",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--original"
          },
          "doc": "Purpose: Write matching original record text from the specified input in place of interval keys.\nValue: Use 0 for keys or 1, 2 or 3 for the corresponding annotation.\nIf omitted: Write interval keys.\nConditions: Use 3 only with a third file. Only records available in the requested source can be written.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--original"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose comparison",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Add explanatory lines and counts to stdout.\nValue: A switch without an argument.\nIf omitted: Use the compact table.\nConditions: Read the resulting report as mixed text.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "debug",
          "label": "Comparison diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--debug"
          },
          "doc": "Purpose: Enable the script's debug data and verbose output.\nValue: A switch without an argument.\nIf omitted: Skip debug detail.\nConditions: This can add extensive text to the report.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The capture contains the comparison table and additional text requested by verbose or debug.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "selection",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Selected interval keys or original rows",
          "doc": "Find the selected class at --out. A later class write can replace the earlier class even in the same invocation.",
          "outputBinding": {
            "glob": [
              "*.gff",
              "*/*.gff",
              "*.gtf",
              "*/*.gtf",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "The capture contains the comparison table and additional text requested by verbose or debug."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr and the exit status for missing files, incompatible comparison modes or malformed records."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl"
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
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              },
              {
                "input": "feature"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "masked"
              },
              {
                "input": "min_mask"
              },
              {
                "input": "no_phase"
              },
              {
                "input": "out"
              },
              {
                "input": "unique1"
              },
              {
                "input": "unique2"
              },
              {
                "input": "shared12"
              },
              {
                "input": "unique3"
              },
              {
                "input": "shared13"
              },
              {
                "input": "shared23"
              },
              {
                "input": "shared123"
              },
              {
                "input": "original"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "three-way-feature",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "feature"
                    }
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "feature"
                        },
                        "value": "gene"
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "feature"
                        },
                        "value": "multiGene"
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "feature"
                        },
                        "value": "singleGene"
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "The fixed implementation stops on all three-way gene comparison modes.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "f3"
              }
            }
          },
          {
            "key": "original-three",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "f3"
              }
            },
            "doc": "Original input 3 requires a third annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "original"
              },
              "value": 3
            }
          },
          {
            "key": "original-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "original"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "original"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "Use 0 for keys or source file 1, 2 or 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "original"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "two",
            "label": "Compare two annotation sets",
            "doc": "Supply the two annotations. Read the comparison summary from stdout. Choose an alternate feature when the records support it.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              },
              {
                "input": "feature"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "masked"
              },
              {
                "input": "min_mask"
              },
              {
                "input": "no_phase"
              },
              {
                "input": "out"
              },
              {
                "input": "unique1"
              },
              {
                "input": "unique2"
              },
              {
                "input": "shared12"
              },
              {
                "input": "unique3"
              },
              {
                "input": "shared13"
              },
              {
                "input": "shared23"
              },
              {
                "input": "shared123"
              },
              {
                "input": "original"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the two annotations. Read the comparison summary from stdout. Choose an alternate feature when the records support it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "f1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f2"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  }
                ]
              },
              {
                "key": "introns",
                "doc": "Compare introns independent of phase and print the expanded table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "f1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f2"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "feature"
                    },
                    "value": "introns"
                  },
                  {
                    "ref": {
                      "input": "no_phase"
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
              }
            ],
            "rules": [
              {
                "key": "select-two",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f2"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "f3"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "three",
            "label": "Compare three annotation sets",
            "doc": "Supply a third compatible annotation for the additional membership counts. Choose an interval or transcript comparison.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              },
              {
                "input": "feature"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "masked"
              },
              {
                "input": "min_mask"
              },
              {
                "input": "no_phase"
              },
              {
                "input": "out"
              },
              {
                "input": "unique1"
              },
              {
                "input": "unique2"
              },
              {
                "input": "shared12"
              },
              {
                "input": "unique3"
              },
              {
                "input": "shared13"
              },
              {
                "input": "shared23"
              },
              {
                "input": "shared123"
              },
              {
                "input": "original"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a third compatible annotation for the additional membership counts. Choose an interval or transcript comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "f1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f2"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f3"
                    },
                    "value": {
                      "class": "File",
                      "location": "third.gtf"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-three",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f3"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "two-write",
            "label": "Write a membership class from two sets",
            "doc": "Set a fresh --out and choose a single membership class. Use --original to write surviving source rows in place of comparison keys. Read counts on stdout and selected records in the named file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "out"
              },
              {
                "input": "unique1"
              },
              {
                "input": "f3"
              },
              {
                "input": "feature"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "masked"
              },
              {
                "input": "min_mask"
              },
              {
                "input": "no_phase"
              },
              {
                "input": "unique2"
              },
              {
                "input": "shared12"
              },
              {
                "input": "unique3"
              },
              {
                "input": "shared13"
              },
              {
                "input": "shared23"
              },
              {
                "input": "shared123"
              },
              {
                "input": "original"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "out"
              },
              {
                "input": "unique1"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set a fresh --out and choose a single membership class. Use --original to write surviving source rows in place of comparison keys. Read counts on stdout and selected records in the named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "f1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f2"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.gff"
                  },
                  {
                    "ref": {
                      "input": "unique1"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-two-write",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "f3"
                        }
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unique1"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unique2"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "shared12"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "selection"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "three-write",
            "label": "Write a membership class from three sets",
            "doc": "Set a fresh --out and choose a single membership class. Use --original to write surviving source rows in place of comparison keys. Read counts on stdout and selected records in the named file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              },
              {
                "input": "out"
              },
              {
                "input": "shared123"
              },
              {
                "input": "feature"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "masked"
              },
              {
                "input": "min_mask"
              },
              {
                "input": "no_phase"
              },
              {
                "input": "unique1"
              },
              {
                "input": "unique2"
              },
              {
                "input": "shared12"
              },
              {
                "input": "unique3"
              },
              {
                "input": "shared13"
              },
              {
                "input": "shared23"
              },
              {
                "input": "original"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "f1"
              },
              {
                "input": "f2"
              },
              {
                "input": "f3"
              },
              {
                "input": "out"
              },
              {
                "input": "shared123"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set a fresh --out and choose a single membership class. Use --original to write surviving source rows in place of comparison keys. Read counts on stdout and selected records in the named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "f1"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f2"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "f3"
                    },
                    "value": {
                      "class": "File",
                      "location": "third.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "selected.gff"
                  },
                  {
                    "ref": {
                      "input": "shared123"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-three-write",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f2"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "f3"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unique1"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unique2"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "shared12"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unique3"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "shared13"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "shared23"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "shared123"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "selection"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The capture contains the comparison table and additional text requested by verbose or debug.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr and the exit status for missing files, incompatible comparison modes or malformed records.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "selection",
            "label": "Selected interval keys or original rows",
            "doc": "Find the selected class at --out. A later class write can replace the earlier class even in the same invocation.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compare_intervals_exact.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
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
      "id": "#accuracy-table",
      "class": "CommandLineTool",
      "label": "Summarize annotation accuracy by feature",
      "doc": "Compare a prediction with reference annotation and pseudogene coordinates. The shell utility sorts a temporary copy of the prediction and calls BRAKER's interval comparison for each requested feature.",
      "baseCommand": [
        "taf-braker3",
        "compute_accuracies.sh"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -30,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the coordinate reference for sensitivity.\nValue: A GFF/GTF-like file on the shared assembly.\nIf omitted: This positional file is required.\nConditions: Use backend-visible paths without spaces for pseudo and prediction; the shell expands those paths unquoted.\nExample: Use \"reference.gtf\"."
        },
        {
          "id": "pseudo",
          "label": "Pseudogene intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference-coordinate pseudogene exclusions.\nValue: A GFF/GTF-like file on the shared assembly.\nIf omitted: This positional file is required.\nConditions: Use backend-visible paths without spaces for pseudo and prediction; the shell expands those paths unquoted.\nExample: Use \"pseudo.gff\"."
        },
        {
          "id": "prediction",
          "label": "Predicted annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": -10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the prediction whose coordinates will be sorted and compared.\nValue: A GFF/GTF-like file on the shared assembly.\nIf omitted: This positional file is required.\nConditions: Use backend-visible paths without spaces for pseudo and prediction; the shell expands those paths unquoted.\nExample: Use \"prediction.gtf\"."
        },
        {
          "id": "features",
          "label": "Feature names",
          "type": {
            "type": "array",
            "items": {
              "type": "record",
              "fields": [
                {
                  "name": "feature",
                  "label": "One comparison feature",
                  "type": {
                    "type": "enum",
                    "symbols": [
                      "gene",
                      "cds",
                      "intron",
                      "introns",
                      "start",
                      "starts",
                      "stop",
                      "stops",
                      "don",
                      "acc",
                      "exon",
                      "single",
                      "initial",
                      "internal",
                      "terminal",
                      "multiGene",
                      "singleGene",
                      "trans"
                    ]
                  },
                  "inputBinding": {
                    "position": 1
                  },
                  "doc": "Purpose: Select the comparison level for one pair of accuracy rows.\nValue: One of gene, cds, intron, introns, start, starts, stop, stops, don, acc, exon, single, initial, internal, terminal, multiGene, singleGene, trans.\nIf omitted: Each list item requires a feature.\nConditions: The spelling determines whether the native helper also ignores phase.\nExample: Use gene to compare complete gene structures."
                }
              ]
            }
          },
          "taffish:inputRole": "value",
          "doc": "Purpose: Choose the ordered comparison levels.\nValue: One or more feature names as separate positional words: gene, cds, intron, introns, start, starts, stop, stops, don, acc, exon, single, initial, internal, terminal, multiGene, singleGene, trans.\nIf omitted: The script prints usage if no feature follows the three files.\nConditions: The singular start, stop and intron cases also disable phase comparison; the native plural spellings do not add that option.\nExample: Use [{\"feature\": \"gene\"}, {\"feature\": \"cds\"}, {\"feature\": \"intron\"}]."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The shell prints feature-labelled Sn and Sp rows; missing upstream data can leave values blank.",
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
          "doc": "The shell prints feature-labelled Sn and Sp rows; missing upstream data can leave values blank."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr as well as the table. This release does not reliably propagate subprocess failure. Fewer than four arguments prints usage and can exit zero."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compute_accuracies.sh"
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
                "input": "reference"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "prediction"
              },
              {
                "input": "features"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "table",
            "label": "Compare named feature levels",
            "doc": "Supply the three positional inputs and one or more feature names. Inspect the labelled table and diagnostics.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "prediction"
              },
              {
                "input": "features"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "prediction"
              },
              {
                "input": "features"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the three positional inputs and one or more feature names. Inspect the labelled table and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": {
                      "class": "File",
                      "location": "pseudo.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "prediction"
                    },
                    "value": {
                      "class": "File",
                      "location": "prediction.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "features"
                    },
                    "value": [
                      {
                        "feature": "gene"
                      },
                      {
                        "feature": "cds"
                      },
                      {
                        "feature": "intron"
                      }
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
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pseudo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "prediction"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "features"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "features"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compute_accuracies.sh",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compute_accuracies.sh",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The shell prints feature-labelled Sn and Sp rows; missing upstream data can leave values blank.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compute_accuracies.sh",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr as well as the table. This release does not reliably propagate subprocess failure. Fewer than four arguments prints usage and can exit zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/compute_accuracies.sh",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Each selection emits one ordered positional word from a record leaf. The Core profile does not support a binding on the array-of-records parent."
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
      "id": "#downsample-training",
      "class": "CommandLineTool",
      "label": "Downsample training transcripts by intron count",
      "doc": "Read training structures grouped by transcript_id and select transcript records using the native Poisson-based sampling rule.",
      "baseCommand": [
        "taf-braker3",
        "downsample_traingenes.pl"
      ],
      "inputs": [
        {
          "id": "in_gtf",
          "label": "Training gene annotation",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--in_gtf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply training records carrying transcript_id attributes.\nValue: A readable training GTF.\nIf omitted: The script stops before all tasks, including queries.\nConditions: Use a coordinate annotation appropriate for the training set.\nExample: Use \"training.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--in_gtf"
          }
        },
        {
          "id": "out_gtf",
          "label": "Sampled annotation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--out_gtf",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the destination for the selected gene structures.\nValue: A writable output pathname.\nIf omitted: The script stops before help or version as well as sampling.\nConditions: Choose a fresh output distinct from the input.\nExample: Use \"sampled.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_gtf"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "lambda_value",
          "label": "Poisson lambda",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--lambda"
          },
          "doc": "Purpose: Set the parameter used by the sampling calculation.\nValue: A nonnegative numeric value.\nIf omitted: Native lambda is 0.\nConditions: The script initializes its pseudorandom generator with 10; do not rely on a stable cross-environment row order.\nExample: Use 1.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lambda"
          }
        },
        {
          "id": "intron_list",
          "label": "Selected intron count list",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--intron_num_lst",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write an additional row of intron count and transcript ID per selected transcript.\nValue: A writable output pathname.\nIf omitted: Only the sampled annotation is requested.\nConditions: Use a second fresh path distinct from the input and main output.\nExample: Use \"selected.tsv\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--intron_num_lst"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Show the utility version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the script's own version on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With both required path arguments supplied, the script prints usage on stdout and exits before opening either file. The program prints its own version on stdout. This is not an analysis result. Outside these queries: The script can report a shortage of single-exon training genes. The selected structures are written to --out_gtf.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "sampled",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Sampled annotations and optional count list",
          "doc": "Find the records at --out_gtf and, when selected, the intron counts and transcript identifiers at --intron_num_lst.",
          "outputBinding": {
            "glob": [
              "*.gtf",
              "*/*.gtf",
              "*.tsv",
              "*/*.tsv"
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
          "doc": "With both required path arguments supplied, the script prints usage on stdout and exits before opening either file. The program prints its own version on stdout. This is not an analysis result. Outside these queries: The script can report a shortage of single-exon training genes. The selected structures are written to --out_gtf."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing path arguments and file open failures are reported before or during processing."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl"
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
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "lambda_value"
              },
              {
                "input": "intron_list"
              },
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
            "key": "sample",
            "label": "Write sampled training transcripts",
            "doc": "Supply both filenames. Set lambda to change the sampling distribution and optionally request a table alongside the GTF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "lambda_value"
              },
              {
                "input": "intron_list"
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
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply both filenames. Set lambda to change the sampling distribution and optionally request a table alongside the GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "training.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_gtf"
                    },
                    "value": "sampled.gtf"
                  }
                ]
              },
              {
                "key": "counts",
                "doc": "Also save the intron count and identifier for each selected transcript.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "training.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_gtf"
                    },
                    "value": "sampled.gtf"
                  },
                  {
                    "ref": {
                      "input": "lambda_value"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "intron_list"
                    },
                    "value": "selected.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample",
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
                            "input": "in_gtf"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_gtf"
                          }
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sampled"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout. Supply both path arguments. This release checks that both names are present before honoring the query and exits before opening either file.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "help"
              },
              {
                "input": "lambda_value"
              },
              {
                "input": "intron_list"
              }
            ],
            "common": [
              {
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "help"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print this utility's usage on stdout. Supply both path arguments. This release checks that both names are present before honoring the query and exits before opening either file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "training.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_gtf"
                    },
                    "value": "sampled.gtf"
                  },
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
                        "input": "in_gtf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "out_gtf"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "version",
            "label": "Show the utility version",
            "doc": "Print the script's own version on stdout. Supply both path arguments. This release checks that both names are present before honoring the query and exits before opening either file.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "version"
              },
              {
                "input": "lambda_value"
              },
              {
                "input": "intron_list"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "in_gtf"
              },
              {
                "input": "out_gtf"
              },
              {
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the script's own version on stdout. Supply both path arguments. This release checks that both names are present before honoring the query and exits before opening either file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "training.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_gtf"
                    },
                    "value": "sampled.gtf"
                  },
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "in_gtf"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_gtf"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The script can report a shortage of single-exon training genes. The selected structures are written to --out_gtf.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing path arguments and file open failures are reported before or during processing.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "sampled",
            "label": "Sampled annotations and optional count list",
            "doc": "Find the records at --out_gtf and, when selected, the intron counts and transcript identifiers at --intron_num_lst.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "With both required path arguments supplied, the script prints usage on stdout and exits before opening either file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
            ]
          },
          {
            "key": "query-version",
            "label": "Version on standard output",
            "doc": "The program prints its own version on stdout. This is not an analysis result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/downsample_traingenes.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#ensure-training-size",
      "class": "CommandLineTool",
      "label": "Rebalance two GeneMark training sets",
      "doc": "Move the best-supported reserve genes into the good set until it reaches the requested size or exhausts the reserve. The script rewrites both files, even when it moves no genes.",
      "baseCommand": [
        "taf-braker3",
        "ensure_n_training_genes.py"
      ],
      "inputs": [
        {
          "id": "good",
          "label": "Good training set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--goodGenes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the existing good training set file for in-place replacement.\nValue: A writable GTF pathname with gene_id records and CDS lines.\nIf omitted: argparse requires this file for the data task.\nConditions: Use distinct disposable copies mounted writable in the backend. Reserve genes are ranked by anchored evidence per CDS; avoid missing CDS and overlapping gene identifiers.\nExample: Use \"/work/copy/good.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--goodGenes"
          }
        },
        {
          "id": "bad",
          "label": "Reserve training set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--badGenes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the existing reserve training set file for in-place replacement.\nValue: A writable GTF pathname with gene_id records and CDS lines.\nIf omitted: argparse requires this file for the data task.\nConditions: Use distinct disposable copies mounted writable in the backend. Reserve genes are ranked by anchored evidence per CDS; avoid missing CDS and overlapping gene identifiers.\nExample: Use \"/work/copy/bad.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--badGenes"
          }
        },
        {
          "id": "minimum",
          "label": "Requested number of good genes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--N"
          },
          "doc": "Purpose: Set the target count of distinct genes in the good set.\nValue: An integer count of genes.\nIf omitted: Required for the data task.\nConditions: If the reserve is insufficient, the output can contain fewer genes than requested.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--N"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "A normal data run writes the two input files in place; stdout is chiefly useful for the help query.",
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
          "doc": "A normal data run writes the two input files in place; stdout is chiefly useful for the help query."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "When the reserve is too small stderr reports that all reserve genes are being used."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py"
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
                "input": "good"
              },
              {
                "input": "bad"
              },
              {
                "input": "minimum"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "rebalance",
            "label": "Top up the good gene set",
            "doc": "Use distinct writable copies and set the target gene count. Inspect both files after completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "good"
              },
              {
                "input": "bad"
              },
              {
                "input": "minimum"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "good"
              },
              {
                "input": "bad"
              },
              {
                "input": "minimum"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use distinct writable copies and set the target gene count. Inspect both files after completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "good"
                    },
                    "value": "/work/copy/good.gtf"
                  },
                  {
                    "ref": {
                      "input": "bad"
                    },
                    "value": "/work/copy/bad.gtf"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-rebalance",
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
                            "input": "good"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "bad"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "minimum"
                          }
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sets"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "good"
              },
              {
                "input": "bad"
              },
              {
                "input": "minimum"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A normal data run writes the two input files in place; stdout is chiefly useful for the help query.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "When the reserve is too small stderr reports that all reserve genes are being used.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "sets",
            "label": "Rewritten good and reserve GTFs",
            "doc": "Read the same two named files. Genes transferred into the good set are removed from the reserve; insufficient reserve is reported on stderr.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/ensure_n_training_genes.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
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
      "id": "#filter-genemark",
      "class": "CommandLineTool",
      "label": "Convert and assess GeneMark predictions",
      "doc": "Convert GeneMark annotation to GTF and optionally separate evidence-supported genes. The native CLI also accepts the two input files positionally; this form uses the explicit names.",
      "baseCommand": [
        "taf-braker3",
        "filterGenemark.pl"
      ],
      "inputs": [
        {
          "id": "models",
          "label": "GeneMark models",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genemark",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the predictions to convert or classify.\nValue: A readable GeneMark GTF.\nIf omitted: The prediction file is required.\nConditions: Use records from the same assembly as any hints.\nExample: Use \"models.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemark"
          }
        },
        {
          "id": "hints",
          "label": "Intron hints",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--hints",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare models with evidence on the same coordinates.\nValue: A GFF hints file containing introns, with optional start/stop hints. Use a deliberately empty file for conversion without evidence.\nIf omitted: With ordinary file output, this version can write a partial converted GTF and then fail while closing an unopened split file. Suppressed summary mode can run without hints.\nConditions: Combining start/stop hints with singleCDSfile can duplicate evidence for single-exon genes.\nExample: Use \"hints.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--hints"
          }
        },
        {
          "id": "output",
          "label": "Converted GTF",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the converted GTF name and prefix for related files.\nValue: A writable output pathname.\nIf omitted: The script strips four characters from the input name for its output prefix, then appends .c.gtf for the converted annotation.\nConditions: Set a fresh basename ending in .gtf in a writable directory. Related filenames use the chosen path minus its last four characters.\nExample: Use \"converted.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "suppress",
          "label": "Suppress main file output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--suppress"
          },
          "doc": "Purpose: Request the report with ordinary conversion and split-file writes disabled.\nValue: A switch without an argument.\nIf omitted: Write the conversion files.\nConditions: The fixed script still opens the single-anchored, good and bad GTFs in append mode in add_single_cds. This can create files even without singleCDSfile. Give a fresh writable output prefix.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--suppress"
          }
        },
        {
          "id": "filter_short",
          "label": "Screen short models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--filterOutShort"
          },
          "doc": "Purpose: Use nearby supported introns to classify suspicious intron-containing models.\nValue: A switch without an argument.\nIf omitted: Skip this extra screen.\nConditions: Use with intron evidence.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filterOutShort"
          }
        },
        {
          "id": "single_cds",
          "label": "Single-exon CDS hints",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--singleCDSfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use CDSpart records when selecting single-exon training structures.\nValue: A GTF-format CDSpart hint file.\nIf omitted: Skip the extra single-exon evidence.\nConditions: Avoid combining with start/stop hints without reviewing duplicated support.\nExample: Use \"single-cds.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--singleCDSfile"
          }
        },
        {
          "id": "cutoff",
          "label": "CDSpart boundary offset",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--cdspart_cutoff"
          },
          "doc": "Purpose: Expand CDSpart hint boundaries by the offset used when building the hints.\nValue: An integer length in bases.\nIf omitted: The shipped implementation initializes this to 0; its help advertises 15.\nConditions: Set the value used to generate the single-exon hints.\nExample: Use 15.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cdspart_cutoff"
          }
        },
        {
          "id": "seed",
          "label": "Supplementation seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--randomSeed"
          },
          "doc": "Purpose: Choose a seed for randomized supplementation of single-exon models.\nValue: An integer seed.\nIf omitted: This script does not explicitly seed that branch.\nConditions: Relevant when the single-exon supplementation branch samples unsupported models.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--randomSeed"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read gene counts, average lengths and support summaries here. Some summaries are undefined when no complete genes are present.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "genemark_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Converted and split annotations",
          "doc": "Read the named converted GTF and prefix.average_gene_length.out. With intron hints the script can also create prefix.f.good.gtf, prefix.f.bad.gtf and anchored subsets. Some subsets use append mode; use a fresh prefix.",
          "outputBinding": {
            "glob": [
              "*.gtf",
              "*/*.gtf",
              "*.out",
              "*/*.out"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read gene counts, average lengths and support summaries here. Some summaries are undefined when no complete genes are present."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect warnings on incomplete gene sets and errors opening inputs and outputs."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl"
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
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              },
              {
                "input": "filter_short"
              },
              {
                "input": "single_cds"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "convert",
            "label": "Convert annotation without external evidence",
            "doc": "Supply the GeneMark GTF and an explicitly empty hints file. Choose a writable output basename. Omitting the hints argument can produce a partial file and a nonzero exit in this release.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              },
              {
                "input": "filter_short"
              },
              {
                "input": "single_cds"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the GeneMark GTF and an explicitly empty hints file. Choose a writable output basename. Omitting the hints argument can produce a partial file and a nonzero exit in this release.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "models"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": {
                      "class": "File",
                      "location": "empty-hints.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "converted.gtf"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-convert",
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
                            "input": "models"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hints"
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
                                  "input": "suppress"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "suppress"
                              },
                              "value": false
                            }
                          ]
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "genemark-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "support",
            "label": "Split genes by evidence",
            "doc": "Supply matching GeneMark annotation and intron hints. Read the converted, good and bad annotations beside the selected output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              },
              {
                "input": "filter_short"
              },
              {
                "input": "single_cds"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply matching GeneMark annotation and intron hints. Read the converted, good and bad annotations beside the selected output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "models"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": {
                      "class": "File",
                      "location": "hints.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "converted.gtf"
                  }
                ]
              },
              {
                "key": "single-exon",
                "doc": "Use separate CDSpart evidence, its known boundary offset and a reproducible seed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "models"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "hints"
                    },
                    "value": {
                      "class": "File",
                      "location": "introns-only.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "converted.gtf"
                  },
                  {
                    "ref": {
                      "input": "single_cds"
                    },
                    "value": {
                      "class": "File",
                      "location": "single-cds.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "cutoff"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "filter_short"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-support",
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
                            "input": "models"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hints"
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
                                  "input": "suppress"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "suppress"
                              },
                              "value": false
                            }
                          ]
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "genemark-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "summary",
            "label": "Inspect the summary with ordinary output suppressed",
            "doc": "Provide the models, enable suppression and set a fresh output prefix in a writable directory. The three supplemental GTF files can still be created. Read counts in stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "models"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              },
              {
                "input": "hints"
              },
              {
                "input": "filter_short"
              },
              {
                "input": "single_cds"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "seed"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "models"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the models, enable suppression and set a fresh output prefix in a writable directory. The three supplemental GTF files can still be created. Read counts in stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "models"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "converted.gtf"
                  },
                  {
                    "ref": {
                      "input": "suppress"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-summary",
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
                            "input": "models"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "suppress"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-side-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "models"
              },
              {
                "input": "hints"
              },
              {
                "input": "output"
              },
              {
                "input": "suppress"
              },
              {
                "input": "filter_short"
              },
              {
                "input": "single_cds"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "seed"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read gene counts, average lengths and support summaries here. Some summaries are undefined when no complete genes are present.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect warnings on incomplete gene sets and errors opening inputs and outputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "genemark-files",
            "label": "Converted and split annotations",
            "doc": "Read the named converted GTF and prefix.average_gene_length.out. With intron hints the script can also create prefix.f.good.gtf, prefix.f.bad.gtf and anchored subsets. Some subsets use append mode; use a fresh prefix.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "summary-side-files",
            "label": "Files opened by single-CDS supplementation",
            "doc": "Even with suppression, the fixed script opens prefix.f.single_anchored.gtf, prefix.f.good.gtf and prefix.f.bad.gtf for append. The usual converted file and average-length file are suppressed.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterGenemark.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#strand-introns",
      "class": "CommandLineTool",
      "label": "Determine strands for intron hints",
      "doc": "Match intron boundaries to a genome FASTA. The program accepts two positional filenames or their named options. This form uses --genome and --introns.",
      "baseCommand": [
        "taf-braker3",
        "filterIntronsFindStrand.pl"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Assembly FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference sequence for the intron coordinates.\nValue: A FASTA file with sequence identifiers matching the GFF.\nIf omitted: The strand task requires the genome.\nConditions: Use exactly the assembly used by the hint provider.\nExample: Use \"assembly.fa\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome"
          }
        },
        {
          "id": "introns",
          "label": "Intron hints",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--introns",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the intron records to orient.\nValue: A GFF file of intron coordinates.\nIf omitted: The strand task requires these records.\nConditions: The contigs must be present in the input FASTA.\nExample: Use \"introns.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--introns"
          }
        },
        {
          "id": "allowed",
          "label": "Accepted splice-site pairs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--allowed",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the donor/acceptor patterns accepted by the strand lookup.\nValue: One comma-separated list; the native option can also be supplied repeatedly.\nIf omitted: The script uses gtag,gcag,atac.\nConditions: The form emits one option holding the whole list; the parser splits comma or whitespace separated patterns.\nExample: Use \"gtag,gcag\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--allowed"
          }
        },
        {
          "id": "score",
          "label": "Copy multiplicity to the score",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--score"
          },
          "doc": "Purpose: Set the score from mult, with 1 as the fallback.\nValue: A switch without an argument.\nIf omitted: Keep the normal score handling.\nConditions: Inspect column six of the emitted GFF.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--score"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Capture the filtered, stranded GFF rows. Ambiguous matches can yield a record on each strand; existing strands are handled by the source's stranded-hint branch.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Capture the filtered, stranded GFF rows. Ambiguous matches can yield a record on each strand; existing strands are handled by the source's stranded-hint branch."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check exit status as well as stdout: some input and sequence-name errors are printed to stdout."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl"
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
                "input": "genome"
              },
              {
                "input": "introns"
              },
              {
                "input": "allowed"
              },
              {
                "input": "score"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "strand",
            "label": "Write stranded intron hints",
            "doc": "Provide the FASTA and its matching introns. Read rows in captured stdout and inspect diagnostics if expected contigs are missing.",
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
                "input": "introns"
              },
              {
                "input": "allowed"
              },
              {
                "input": "score"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "introns"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the FASTA and its matching introns. Read rows in captured stdout and inspect diagnostics if expected contigs are missing.",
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
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "introns"
                    },
                    "value": {
                      "class": "File",
                      "location": "introns.gff"
                    }
                  }
                ]
              },
              {
                "key": "score",
                "doc": "Restrict accepted pairs and write multiplicity in the score column.",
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
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "introns"
                    },
                    "value": {
                      "class": "File",
                      "location": "introns.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "allowed"
                    },
                    "value": "gtag,gcag"
                  },
                  {
                    "ref": {
                      "input": "score"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-strand",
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
                            "input": "genome"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "introns"
                          }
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "genome"
              },
              {
                "input": "introns"
              },
              {
                "input": "allowed"
              },
              {
                "input": "score"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Capture the filtered, stranded GFF rows. Ambiguous matches can yield a record on each strand; existing strands are handled by the source's stranded-hint branch.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check exit status as well as stdout: some input and sequence-name errors are printed to stdout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filterIntronsFindStrand.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#filter-augustus",
      "class": "CommandLineTool",
      "label": "Select models supported by one evidence source",
      "doc": "Parse unmodified AUGUSTUS predictions including their evidence comments. Select transcript identifiers with support of the chosen source.",
      "baseCommand": [
        "taf-braker3",
        "filter_augustus_gff.pl"
      ],
      "inputs": [
        {
          "id": "predictions",
          "label": "Predictions and evidence comments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose native AUGUSTUS GFF output.\nValue: One readable GFF carrying transcript identifiers and support comments.\nIf omitted: Required for counting or writing models.\nConditions: A GTF stripped of the native evidence comments cannot supply the required support information.\nExample: Use \"augustus.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--in"
          }
        },
        {
          "id": "source_code",
          "label": "Evidence source",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--src",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the source tag used in the support comments.\nValue: One source at a time, for example P for protein or E for RNA-derived evidence.\nIf omitted: Required for counting or writing models.\nConditions: Use a source tag present in this release's input. The implementation interpolates it into a match expression.\nExample: Use \"P\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--src"
          }
        },
        {
          "id": "output",
          "label": "Supported transcripts GTF",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write retained transcript records to the nominated file.\nValue: A writable output pathname.\nIf omitted: Print the number of supported transcript IDs.\nConditions: The file is opened for replacement; give a fresh path distinct from the input.\nExample: Use \"supported.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Show the utility version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the script's own version on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. The program prints its own version on stdout. This is not an analysis result. Outside these queries: With no destination, stdout is the number of retained transcript IDs. A file-writing request sends retained GTF rows to the selected destination instead.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "supported",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Supported transcript records",
          "doc": "Read --out for the retained GTF rows. An empty match set can yield an empty file.",
          "outputBinding": {
            "glob": [
              "*.gtf",
              "*/*.gtf",
              "*.gff",
              "*/*.gff"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. The program prints its own version on stdout. This is not an analysis result. Outside these queries: With no destination, stdout is the number of retained transcript IDs. A file-writing request sends retained GTF rows to the selected destination instead."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect the input format and file open diagnostics when expected support cannot be found."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl"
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
                "input": "predictions"
              },
              {
                "input": "source_code"
              },
              {
                "input": "output"
              },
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
            "key": "count",
            "label": "Count supported transcripts",
            "doc": "Supply the native GFF and one evidence tag, leave the output path empty, and read the count from stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "predictions"
              },
              {
                "input": "source_code"
              },
              {
                "input": "output"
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
                "input": "predictions"
              },
              {
                "input": "source_code"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the native GFF and one evidence tag, leave the output path empty, and read the count from stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "predictions"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "source_code"
                    },
                    "value": "P"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-count",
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
                            "input": "predictions"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "source_code"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "write",
            "label": "Write supported transcript records",
            "doc": "Supply a separate output path with the GFF and tag. Retrieve the resulting GTF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "predictions"
              },
              {
                "input": "source_code"
              },
              {
                "input": "output"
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
                "input": "predictions"
              },
              {
                "input": "source_code"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a separate output path with the GFF and tag. Retrieve the resulting GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "predictions"
                    },
                    "value": {
                      "class": "File",
                      "location": "augustus.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "source_code"
                    },
                    "value": "P"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "supported.gtf"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-write",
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
                            "input": "predictions"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "source_code"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "supported"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "predictions"
              },
              {
                "input": "source_code"
              },
              {
                "input": "output"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "version",
            "label": "Show the utility version",
            "doc": "Print the script's own version on stdout.",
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
                "input": "predictions"
              },
              {
                "input": "source_code"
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
                "input": "version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the script's own version on stdout.",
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
                      "op": "eq",
                      "ref": {
                        "input": "version"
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
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-version"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With no destination, stdout is the number of retained transcript IDs. A file-writing request sends retained GTF rows to the selected destination instead.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect the input format and file open diagnostics when expected support cannot be found.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "supported",
            "label": "Supported transcript records",
            "doc": "Read --out for the retained GTF rows. An empty match set can yield an empty file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
            ]
          },
          {
            "key": "query-version",
            "label": "Version on standard output",
            "doc": "The program prints its own version on stdout. This is not an analysis result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/filter_augustus_gff.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#genes-in-introns",
      "class": "CommandLineTool",
      "label": "Find complete candidates inside annotated introns",
      "doc": "Read candidate transcript and intron records from the first annotation and a joingenes annotation for coordinate comparison. The code tests containment, then compares candidates with joingenes coordinates. Inspect the output when exact duplicate exclusion matters.",
      "baseCommand": [
        "taf-braker3",
        "findGenesInIntrons.pl"
      ],
      "inputs": [
        {
          "id": "predictions",
          "label": "Input predictions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--in_gff",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply candidate transcript features and enclosing introns.\nValue: A GTF-like annotation with transcript_id attributes, introns and start/stop codons.\nIf omitted: The data task requires this file.\nConditions: Only models with both inferred boundaries survive the completeness filter.\nExample: Use \"predictions.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--in_gff"
          }
        },
        {
          "id": "joined",
          "label": "Joingenes predictions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--jg_gff",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the annotation consulted when comparing candidate boundaries.\nValue: A corresponding GTF-like file.\nIf omitted: The data task requires this file.\nConditions: Sequence identifiers must match. The fixed code iterates a nested identifier table inconsistently; an apparent duplicate can remain.\nExample: Use \"joined.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--jg_gff"
          }
        },
        {
          "id": "output",
          "label": "Intronic models file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out_gff",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the retained candidate records.\nValue: A writable output pathname.\nIf omitted: The data task requires a destination.\nConditions: Use a fresh GTF filename; lack of matching complete models may yield an empty file.\nExample: Use \"intronic.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out_gff"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "verbose",
          "label": "Verbose switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Pass the native developer verbose option.\nValue: A switch without an argument.\nIf omitted: Skip this developer option.\nConditions: The fixed script accepts the option; additional visible diagnostics depend on the code path.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "debug",
          "label": "Debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--debug"
          },
          "doc": "Purpose: Pass the native developer debug option.\nValue: A switch without an argument.\nIf omitted: Skip this developer option.\nConditions: The fixed script accepts the option; additional visible diagnostics depend on the code path.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The selected gene records go to --out_gff. Calling the script without arguments displays usage.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "models",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Intronic candidate records",
          "doc": "Read the GTF at --out_gff and compare retained identifiers and boundaries against both original inputs.",
          "outputBinding": {
            "glob": [
              "*.gtf",
              "*/*.gtf",
              "*.gff",
              "*/*.gff"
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
          "doc": "The selected gene records go to --out_gff. Calling the script without arguments displays usage."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing named files, missing output and file open errors are reported by the script."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl"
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
                "input": "predictions"
              },
              {
                "input": "joined"
              },
              {
                "input": "output"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "find",
            "label": "Write intronic candidates",
            "doc": "Supply predictions and their joingenes comparison and choose a fresh GTF. Inspect the candidate rows by contig and coordinate.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "predictions"
              },
              {
                "input": "joined"
              },
              {
                "input": "output"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "predictions"
              },
              {
                "input": "joined"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply predictions and their joingenes comparison and choose a fresh GTF. Inspect the candidate rows by contig and coordinate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "predictions"
                    },
                    "value": {
                      "class": "File",
                      "location": "predictions.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "joined"
                    },
                    "value": {
                      "class": "File",
                      "location": "joined.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "intronic.gtf"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-find",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "predictions"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "joined"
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "models"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected gene records go to --out_gff. Calling the script without arguments displays usage.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing named files, missing output and file open errors are reported by the script.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "models",
            "label": "Intronic candidate records",
            "doc": "Read the GTF at --out_gff and compare retained identifiers and boundaries against both original inputs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/findGenesInIntrons.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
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
      "id": "#protein-mapping-stdin",
      "class": "CommandLineTool",
      "label": "Convert an intron mapping stream to BRAKER hints",
      "doc": "The native filter takes no filename arguments. Feed tab-delimited mapping records on stdin and close it at EOF. The CWL adapter opens one finite File as stdin.",
      "baseCommand": [
        "taf-braker3",
        "gatech_pmp2hints.pl"
      ],
      "inputs": [
        {
          "id": "stdin_file",
          "label": "Finite mapping input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide records through the native standard input stream.\nValue: A finite File with tab-delimited mapping rows, no headings.\nIf omitted: The named CWL stream adapter requires a File.\nConditions: Each row must contain the columns used for sequence, source, start, end, score, strand and phase.\nExample: Use \"mapping.gff\"."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The captured GFF stream contains intron rows. The sixth field supplies both the output score and the mult attribute; the new attributes start with src=P.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Supply the finite mapping record stream and close it at end of input."
        },
        "stdout": {
          "role": "data",
          "doc": "The captured GFF stream contains intron rows. The sixth field supplies both the output score and the mult attribute; the new attributes start with src=P."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The script does little input checking. Supplying malformed or header rows can emit malformed output or warnings."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/gatech_pmp2hints.pl"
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
                "input": "stdin_file"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "convert",
            "label": "Convert the finite mapping stream",
            "doc": "Provide the tabular input on stdin. Retrieve the converted intron GFF from captured stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The filter reads data from stdin up to EOF."
            },
            "inputs": [
              {
                "input": "stdin_file"
              }
            ],
            "common": [
              {
                "input": "stdin_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the tabular input on stdin. Retrieve the converted intron GFF from captured stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "mapping.gff"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "mapping.gff"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-convert",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stdin_file"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/gatech_pmp2hints.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/gatech_pmp2hints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The captured GFF stream contains intron rows. The sixth field supplies both the output score and the mult attribute; the new attributes start with src=P.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/gatech_pmp2hints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The script does little input checking. Supplying malformed or header rows can emit malformed output or warnings.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/gatech_pmp2hints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "stdin_file supplies standard CWL stdin and is never emitted as an argv word. The underlying filter reads its finite stream directly."
        }
      },
      "stdin": "$(inputs.stdin_file.path)"
    },
    {
      "id": "#etp-hints",
      "class": "CommandLineTool",
      "label": "Gather annotation hints from a completed GeneMark-ETP run",
      "doc": "The BRAKER manual and braker.pl help describe this script as a way to prepare extrinsic hints from an existing ETP run. It reads run products and appends converted records to a destination.",
      "baseCommand": [
        "taf-braker3",
        "get_etp_hints.py"
      ],
      "inputs": [
        {
          "id": "scripts",
          "label": "ETP scripts directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genemark_scripts",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the directory containing executable format_back.pl.\nValue: An existing directory visible to the backend.\nIf omitted: The parser accepts omission but the data task needs this location.\nConditions: Use shell-safe paths without whitespace. This version treats a top-level proteins.fa entry as a subdirectory name and tests fallback children relative to its current directory; verify the actual tree.\nExample: Use \"etp-scripts\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--genemark_scripts"
          }
        },
        {
          "id": "work",
          "label": "Completed ETP directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--etp_wdir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide a completed ETP tree with the nonHC trace, protein hints and rnaseq/hints/hintsfile_merged.gff.\nValue: An existing directory visible to the backend.\nIf omitted: The parser accepts omission but the data task needs this location.\nConditions: Use shell-safe paths without whitespace. This version treats a top-level proteins.fa entry as a subdirectory name and tests fallback children relative to its current directory; verify the actual tree.\nExample: Use \"etp-run\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--etp_wdir"
          }
        },
        {
          "id": "out",
          "label": "Combined hints file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append converted and concatenated records to this GFF filename.\nValue: A writable output pathname.\nIf omitted: The program has no usable output-name default.\nConditions: Start with a fresh file. This release appends the merged RNA hints twice and can leave partial records after a child failure.\nExample: Use \"combined.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Data are appended to --out; a successful process need not print data to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "hints",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Appended ETP hints",
          "doc": "Retrieve --out. Check its content and stderr, including incomplete conversion, repeated merged RNA hints and pre-existing content.",
          "outputBinding": {
            "glob": [
              "*.gff",
              "*/*.gff",
              "*.gtf",
              "*/*.gtf"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Data are appended to --out; a successful process need not print data to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect child diagnostics and all expected input files. The script ignores child process return codes, so a zero exit can accompany partial results."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py"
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
                "input": "scripts"
              },
              {
                "input": "work"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "gather",
            "label": "Gather hints from an existing run",
            "doc": "Supply the fixed GeneMark scripts directory, its completed ETP working tree and a fresh output name. Check expected records in the output file after the call.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "scripts"
              },
              {
                "input": "work"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "scripts"
              },
              {
                "input": "work"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the fixed GeneMark scripts directory, its completed ETP working tree and a fresh output name. Check expected records in the output file after the call.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "scripts"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "etp-scripts"
                    }
                  },
                  {
                    "ref": {
                      "input": "work"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "etp-run"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "combined.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gather",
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
                            "input": "scripts"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "work"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hints"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "scripts"
              },
              {
                "input": "work"
              },
              {
                "input": "out"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Data are appended to --out; a successful process need not print data to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect child diagnostics and all expected input files. The script ignores child process return codes, so a zero exit can accompany partial results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "hints",
            "label": "Appended ETP hints",
            "doc": "Retrieve --out. Check its content and stderr, including incomplete conversion, repeated merged RNA hints and pre-existing content.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_etp_hints.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#gc-content",
      "class": "CommandLineTool",
      "label": "Summarize GC content in sequence windows",
      "doc": "Compute window GC fractions over a FASTA and print requested percentiles. N characters are removed. The fixed implementation's sequence_length value is its own running window counter; it can omit short or terminal pieces.",
      "baseCommand": [
        "taf-braker3",
        "get_gc_content.py"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Sequence FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembly to summarize.\nValue: Readable FASTA with unique complete headings.\nIf omitted: Required for the summary or plot.\nConditions: Use sequences sufficiently long for the chosen window size. An empty window set need not produce percentile lines.\nExample: Use \"assembly.fa\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sequences"
          }
        },
        {
          "id": "window",
          "label": "Window size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--window_size"
          },
          "doc": "Purpose: Choose the number of bases per GC window.\nValue: A positive integer number of bases.\nIf omitted: The default is 10000.\nConditions: Short sequences can produce no windows with a large value.\nExample: Use 100.",
          "taffish:cli": {
            "origin": "local",
            "long": "--window_size"
          }
        },
        {
          "id": "percentiles",
          "label": "Percentiles to report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--percentiles",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the percentile labels to report in order.\nValue: Comma-separated integers from 0 through 100 inclusive.\nIf omitted: The default is 5,95.\nConditions: The calculation can differ with optional NumPy availability; the pure-Python path indexes sorted windows.\nExample: Use \"10,50,90\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--percentiles"
          }
        },
        {
          "id": "print_length",
          "label": "Native length-report switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--print_sequence_length"
          },
          "doc": "Purpose: Pass the script's documented length-report option.\nValue: A switch without an argument.\nIf omitted: The current code still prints the sequence_length line.\nConditions: This version prints the running count unconditionally; compare with a direct FASTA count when absolute length matters.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--print_sequence_length"
          }
        },
        {
          "id": "draw",
          "label": "Draw a text plot",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--draw_gc_content"
          },
          "doc": "Purpose: Print the per-sequence GC plots after the numeric summary.\nValue: A switch without an argument.\nIf omitted: Print summary values only.\nConditions: Prepare enough windows for every sequence and valid drawing dimensions.\nExample: Use true.",
          "taffish:cli": {
            "origin": "local",
            "long": "--draw_gc_content"
          }
        },
        {
          "id": "width",
          "label": "Plot width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--drawing_length"
          },
          "doc": "Purpose: Choose the maximum row width in characters.\nValue: A positive integer in characters or rows.\nIf omitted: The default is 80.\nConditions: Only used with draw_gc_content. Choose width greater than 3 and height greater than 1 for a meaningful plot.\nExample: Use 60.",
          "taffish:cli": {
            "origin": "local",
            "long": "--drawing_length"
          }
        },
        {
          "id": "height",
          "label": "Plot height",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--drawing_height"
          },
          "doc": "Purpose: Choose the number of plot rows per sequence.\nValue: A positive integer in characters or rows.\nIf omitted: The default is 10.\nConditions: Only used with draw_gc_content. Choose width greater than 3 and height greater than 1 for a meaningful plot.\nExample: Use 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--drawing_height"
          }
        },
        {
          "id": "delimiter",
          "label": "Label/value separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--delimiter",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the separator printed after summary labels.\nValue: A literal string.\nIf omitted: Use a single space.\nConditions: The separator is output text; it does not change the input FASTA format.\nExample: Use \",\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--delimiter"
          }
        },
        {
          "id": "memory",
          "label": "Input chunk size in GB",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--max_mem_size"
          },
          "doc": "Purpose: Choose the maximum characters requested per FASTA read.\nValue: A positive number in decimal gigabytes.\nIf omitted: The script requests chunks of 4 GB.\nConditions: This sets the read chunk size, not a measured peak process memory limit.\nExample: Use 0.1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_mem_size"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read the sequence_length line and, when there are collected windows, the percentile lines. The optional character plot is also printed to stdout.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read the sequence_length line and, when there are collected windows, the percentile lines. The optional character plot is also printed to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Duplicate FASTA headings, invalid percentiles or unsuitable plot dimensions can stop the program."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py"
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
                "input": "sequences"
              },
              {
                "input": "window"
              },
              {
                "input": "percentiles"
              },
              {
                "input": "print_length"
              },
              {
                "input": "draw"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "memory"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "summary",
            "label": "Print window GC percentiles",
            "doc": "Supply one FASTA. Read the length counter and returned window percentiles on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "window"
              },
              {
                "input": "percentiles"
              },
              {
                "input": "print_length"
              },
              {
                "input": "draw"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "memory"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "sequences"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one FASTA. Read the length counter and returned window percentiles on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  }
                ]
              },
              {
                "key": "percentiles",
                "doc": "Compute three percentiles from 100-base windows with a comma separator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "percentiles"
                    },
                    "value": "10,50,90"
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  },
                  {
                    "ref": {
                      "input": "memory"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "print_length"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-summary",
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
                            "input": "sequences"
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
                                  "input": "draw"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "draw"
                              },
                              "value": false
                            }
                          ]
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "plot",
            "label": "Print a per-sequence text plot",
            "doc": "Supply a sufficiently long FASTA and enable drawing. Read the summary and plots from stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequences"
              },
              {
                "input": "draw"
              },
              {
                "input": "window"
              },
              {
                "input": "percentiles"
              },
              {
                "input": "print_length"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "memory"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "draw"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a sufficiently long FASTA and enable drawing. Read the summary and plots from stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "draw"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "dimensions",
                "doc": "Use 100-base windows and request a 60-character, eight-row plot.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "draw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 60
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 8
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sequences"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "draw"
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "sequences"
              },
              {
                "input": "window"
              },
              {
                "input": "percentiles"
              },
              {
                "input": "print_length"
              },
              {
                "input": "draw"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "memory"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the sequence_length line and, when there are collected windows, the percentile lines. The optional character plot is also printed to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Duplicate FASTA headings, invalid percentiles or unsuitable plot dimensions can stop the program.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/get_gc_content.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#classify-protein-hints",
      "class": "CommandLineTool",
      "label": "Classify a ProtHint annotation for AUGUSTUS",
      "doc": "Convert evidence rows to BRAKER's AUGUSTUS-format protein hints. The script normalizes multiplicity by its median and uses fixed coefficients and alignment scores to assign a score of 0 or 2.",
      "baseCommand": [
        "taf-braker3",
        "log_reg_prothints.pl"
      ],
      "inputs": [
        {
          "id": "prothint",
          "label": "ProtHint evidence GFF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--prothint",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply evidence records to classify.\nValue: A tab-separated GFF with numeric multiplicity in column six and al_score=...; in attributes.\nIf omitted: The classifier cannot open its input.\nConditions: Use nonempty data with a nonzero median multiplicity.\nExample: Use \"prothint.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--prothint"
          }
        },
        {
          "id": "out",
          "label": "Classified hints GFF",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the converted annotation.\nValue: A writable output pathname.\nIf omitted: No destination is available for a data run.\nConditions: Use a distinct writable path; existing content is replaced.\nExample: Use \"classified.gff\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--out"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "coef0",
          "label": "Intercept",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--coef0"
          },
          "doc": "Purpose: Pass the coefficient option accepted by the native command.\nValue: A numeric coefficient.\nIf omitted: The declared default is -4.00529.\nConditions: The 3.0.8-r1 scoring expression uses literal constants. Changing this option does not change the resulting classes.\nExample: Use -4.00529.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coef0"
          }
        },
        {
          "id": "coef1",
          "label": "Multiplicity coefficient",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--coef1"
          },
          "doc": "Purpose: Pass the coefficient option accepted by the native command.\nValue: A numeric coefficient.\nIf omitted: The declared default is 4.73909.\nConditions: The 3.0.8-r1 scoring expression uses literal constants. Changing this option does not change the resulting classes.\nExample: Use 4.73909.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coef1"
          }
        },
        {
          "id": "coef2",
          "label": "Alignment coefficient",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--coef2"
          },
          "doc": "Purpose: Pass the coefficient option accepted by the native command.\nValue: A numeric coefficient.\nIf omitted: The declared default is 9.09026.\nConditions: The 3.0.8-r1 scoring expression uses literal constants. Changing this option does not change the resulting classes.\nExample: Use 9.09026.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coef2"
          }
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The native script prints the number of normalized input rows without a terminating newline. The GFF data are written to --out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "converted",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Classified hints",
          "doc": "Read --out for GFF records with src=P, mult, pri and al_score attributes. The stdout row count alone does not establish classification quality.",
          "outputBinding": {
            "glob": [
              "*.gff",
              "*/*.gff",
              "*.gtf",
              "*/*.gtf"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The native script prints the number of normalized input rows without a terminating newline. The GFF data are written to --out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An empty input, zero median, missing al_score attributes or unavailable Perl modules can yield warnings or failure."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl"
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
                "input": "prothint"
              },
              {
                "input": "out"
              },
              {
                "input": "coef0"
              },
              {
                "input": "coef1"
              },
              {
                "input": "coef2"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "classify",
            "label": "Classify and write evidence hints",
            "doc": "Provide a populated evidence file and a fresh output GFF. Read the transformed rows from that file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "prothint"
              },
              {
                "input": "out"
              },
              {
                "input": "coef0"
              },
              {
                "input": "coef1"
              },
              {
                "input": "coef2"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "prothint"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a populated evidence file and a fresh output GFF. Read the transformed rows from that file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "prothint"
                    },
                    "value": {
                      "class": "File",
                      "location": "prothint.gff"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "classified.gff"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classify",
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
                            "input": "prothint"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "converted"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "prothint"
              },
              {
                "input": "out"
              },
              {
                "input": "coef0"
              },
              {
                "input": "coef1"
              },
              {
                "input": "coef2"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native script prints the number of normalized input rows without a terminating newline. The GFF data are written to --out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An empty input, zero median, missing al_score attributes or unavailable Perl modules can yield warnings or failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "converted",
            "label": "Classified hints",
            "doc": "Read --out for GFF records with src=P, mult, pri and al_score attributes. The stdout row count alone does not establish classification quality.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/log_reg_prothints.pl",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#sort-genemark",
      "class": "CommandLineTool",
      "label": "Sort and renumber GeneMark predictions",
      "doc": "Sort predictions by coordinates and rewrite gene_id and transcript_id in the emitted GTF. This release expects at most one transcript per gene.",
      "baseCommand": [
        "taf-braker3",
        "sortGeneMark.py"
      ],
      "inputs": [
        {
          "id": "input_gtf",
          "label": "GeneMark prediction GTF",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a prediction with gene_id and transcript_id attributes.\nValue: A readable GeneMark GTF with one transcript per gene.\nIf omitted: argparse requires this positional input.\nConditions: The script creates its temporary file beside the real input and passes unquoted pathnames to sort. Use a disposable copy in a backend-writable directory with shell-safe names and no whitespace.\nExample: Use \"unsorted.gtf\"."
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read the sorted GTF with newly assigned identifiers on stdout. Header/comment lines are omitted.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: Read the sorted GTF with newly assigned identifiers on stdout. Header/comment lines are omitted."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Multiple transcripts assigned to one gene cause an error, potentially after earlier rows have been printed. A failed run can leave the temporary file behind."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py"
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
                "input": "input_gtf"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "sort",
            "label": "Print coordinate-sorted models",
            "doc": "Provide the input file, make its directory writable in the runtime, and retrieve the reordered and renumbered rows from stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_gtf"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "input_gtf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the input file, make its directory writable in the runtime, and retrieve the reordered and renumbered rows from stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "unsorted.gtf"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sort",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_gtf"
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
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "input_gtf"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the sorted GTF with newly assigned identifiers on stdout. Header/comment lines are omitted.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Multiple transcripts assigned to one gene cause an error, potentially after earlier rows have been printed. A failed run can leave the temporary file behind.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/sortGeneMark.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
      "id": "#add-utrs",
      "class": "CommandLineTool",
      "label": "Extend gene models with transcript-supported UTRs",
      "doc": "Match predicted gene models with assembled StringTie transcripts on the same assembly, select a compatible transcript, infer UTR features and update gene and transcript coordinates in GTF output.",
      "baseCommand": [
        "taf-braker3",
        "stringtie2utr.py"
      ],
      "inputs": [
        {
          "id": "genes",
          "label": "Predicted gene models",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genes",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply coding gene models, e.g. from BRAKER, AUGUSTUS or TSEBRA.\nValue: A BRAKER-style GTF with gene and transcript identifiers.\nIf omitted: Required by argparse.\nConditions: The parser keys gene and transcript header rows by their entire ninth column (bare IDs in the example format). Feature rows use quoted gene_id and transcript_id attributes. Match the transcript assembly coordinates.\nExample: Use \"genes.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--genes",
            "short": "-g"
          }
        },
        {
          "id": "transcripts",
          "label": "StringTie assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--stringtie",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the assembled transcript models used to infer boundaries.\nValue: StringTie feature records with the gene_id and transcript_id attributes consumed by the parser.\nIf omitted: Required by argparse.\nConditions: For the single-exon overlap path, the transcript row needs gene_id followed by transcript_id in quoted, semicolon-terminated form. A bare ID in the StringTie transcript row can raise an exception.\nExample: Use \"transcripts.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--stringtie",
            "short": "-s"
          }
        },
        {
          "id": "out",
          "label": "Extended models GTF",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose where to write gene models and supported UTR features.\nValue: A writable output pathname.\nIf omitted: Required by argparse.\nConditions: Give a new output filename distinct from both inputs.\nExample: Use \"with-utrs.gtf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "help",
          "label": "Show utility help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this utility's usage on stdout.\nValue: A switch without an argument.\nIf omitted: Continue normal argument processing.\nConditions: Use the dedicated query example.\nExample: Use true.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The resulting annotation is written to the requested output file; stdout is not the annotated GTF.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "extended",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Extended annotation",
          "doc": "Read --output for the annotated GTF. Models and transcript bounds reflect the matched evidence that the script could parse.",
          "outputBinding": {
            "glob": [
              "*.gtf",
              "*/*.gtf"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Outside these queries: The resulting annotation is written to the requested output file; stdout is not the annotated GTF."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for dependency, parsing and input errors. A transcript without a compatible match need not gain a UTR."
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
          "date": "2026-11-24",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py"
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
                "input": "genes"
              },
              {
                "input": "transcripts"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "extend",
            "label": "Write models with supported UTRs",
            "doc": "Supply the predictions and matching StringTie assembly and choose a fresh file for the extended GTF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genes"
              },
              {
                "input": "transcripts"
              },
              {
                "input": "out"
              },
              {
                "input": "help"
              }
            ],
            "common": [
              {
                "input": "genes"
              },
              {
                "input": "transcripts"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the predictions and matching StringTie assembly and choose a fresh file for the extended GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genes"
                    },
                    "value": {
                      "class": "File",
                      "location": "genes.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "transcripts"
                    },
                    "value": {
                      "class": "File",
                      "location": "transcripts.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "with-utrs.gtf"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-extend",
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
                            "input": "genes"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "transcripts"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "extended"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "help",
            "label": "Show utility help",
            "doc": "Print this utility's usage on stdout.",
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
                "input": "genes"
              },
              {
                "input": "transcripts"
              },
              {
                "input": "out"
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
                "doc": "Print this utility's usage on stdout.",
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
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
                  "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The resulting annotation is written to the requested output file; stdout is not the annotated GTF.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for dependency, parsing and input errors. A transcript without a compatible match need not gain a UTR.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "extended",
            "label": "Extended annotation",
            "doc": "Read --output for the annotated GTF. Models and transcript bounds reflect the matched evidence that the script could parse.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-1/source/release/opt/BRAKER/scripts/stringtie2utr.py",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/owned-source-inventory.json",
              "../../../../../../logs/bio/tools/braker3/3.0.8-r1/rev-2/native-03/stdout.json"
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
