{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 1,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "partial",
  "taffish:entryBasis": "The indexed AMD64 package ships four fpocket programs and four fpocket project scripts. All four programs and createMDPocketInputFile.py have usable task forms. cluster2pdb_v.py reads local clustering records and doCleanPDBs.py writes copies without heteroatoms. Both import the absent PDBpy module. extractISOPdb.py reads a DX grid, an output PDB name and an isovalue. Its NumPy import fails in this image. Their /usr/bin/python interpreter is also absent. The package guide and built-in usage queries document these limits. The captured source.txt identifies upstream 4.2.3 even though the native usage banners say 4.0.",
  "taffish:app": {
    "repository": "https://github.com/taffish/fpocket",
    "name": "fpocket",
    "version": "4.2.3-r1",
    "command": "taf-fpocket"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an fpocket task",
      "doc": "Read the packaged guide with --help or -h. Use a single structure for fpocket, a frame list or trajectory for MDpocket, a known-ligand list for Dpocket, and an apo/holo list for Tpocket. The snapshot helper prepares an ordered text list. Three further packaged scripts have missing imports as described in this document's entry coverage.",
      "baseCommand": [
        "taf-fpocket",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH usage and packaged program names.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the TAFFISH usage and packaged program names."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#release",
            "#preview",
            "#help-fpocket",
            "#help-mdpocket",
            "#help-dpocket",
            "#help-tpocket",
            "#scan",
            "#scan-shared",
            "#md-list",
            "#md-trajectory",
            "#known-ligands",
            "#paired",
            "#paired-names",
            "#snapshot-list",
            "#snapshot-shared"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose an fpocket task",
            "doc": "Read the packaged guide with --help or -h. Use a single structure for fpocket, a frame list or trajectory for MDpocket, a known-ligand list for Dpocket, and an apo/holo list for Tpocket. The snapshot helper prepares an ordered text list. Three further packaged scripts have missing imports as described in this document's entry coverage.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---help/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the packaged guide with --help or -h. Use a single structure for fpocket, a frame list or trajectory for MDpocket, a known-ligand list for Dpocket, and an apo/holo list for Tpocket. The snapshot helper prepares an ordered text list. Three further packaged scripts have missing imports as described in this document's entry coverage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH usage and packaged program names.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Identify the package release",
      "doc": "Use --version or -v at the outer launcher to read the packaging version and canonical repository. This query takes no structure.",
      "baseCommand": [
        "taf-fpocket",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The package, 4.2.3-r1 version, TOOL kind and repository appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "The package, 4.2.3-r1 version, TOOL kind and repository appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Identify the package release",
            "doc": "Use --version or -v at the outer launcher to read the packaging version and canonical repository. This query takes no structure.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---version/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --version or -v at the outer launcher to read the packaging version and canonical repository. This query takes no structure.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The package, 4.2.3-r1 version, TOOL kind and repository appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default launch",
      "doc": "Print the backend command for the default fpocket program. For a manual preview append the program name and its arguments to --compile. A separator supplied after --compile is forwarded literally.",
      "baseCommand": [
        "taf-fpocket",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The compiled command contains the AMD64 image and the default fpocket executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "The compiled command contains the AMD64 image and the default fpocket executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Preview the default launch",
            "doc": "Print the backend command for the default fpocket program. For a manual preview append the program name and its arguments to --compile. A separator supplied after --compile is forwarded literally.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/docker/none/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the backend command for the default fpocket program. For a manual preview append the program name and its arguments to --compile. A separator supplied after --compile is forwarded literally.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The compiled command contains the AMD64 image and the default fpocket executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/docker/none/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/docker/none/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-fpocket",
      "class": "CommandLineTool",
      "label": "Read fpocket usage",
      "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
      "baseCommand": [
        "taf-fpocket",
        "fpocket"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Read fpocket usage",
            "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/fpocket/no-arguments/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/fpocket/no-arguments/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/fpocket/no-arguments/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-mdpocket",
      "class": "CommandLineTool",
      "label": "Read mdpocket usage",
      "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
      "baseCommand": [
        "taf-fpocket",
        "mdpocket"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Read mdpocket usage",
            "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/mdpocket/no-arguments/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/mdpocket/no-arguments/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/mdpocket/no-arguments/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-dpocket",
      "class": "CommandLineTool",
      "label": "Read dpocket usage",
      "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
      "baseCommand": [
        "taf-fpocket",
        "dpocket"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Read dpocket usage",
            "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/dpocket/no-arguments/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/dpocket/no-arguments/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/dpocket/no-arguments/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#help-tpocket",
      "class": "CommandLineTool",
      "label": "Read tpocket usage",
      "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
      "baseCommand": [
        "taf-fpocket",
        "tpocket"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The recorded query completed with an empty error stream.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The recorded query completed with an empty error stream."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Read tpocket usage",
            "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "rules": [],
            "suggestions": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/tpocket/no-arguments/stdout"
            ],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the explicit native program with no arguments. Its usage and missing-input message print together and the program exits zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native usage on stdout. Analysis requires the data described in the matching task form.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/tpocket/no-arguments/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The recorded query completed with an empty error stream.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/tpocket/no-arguments/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#scan",
      "class": "CommandLineTool",
      "label": "Read a PDB or mmCIF file",
      "doc": "Read one PDB or mmCIF through the indexed fpocket program. The default wrapper also forwards a leading -- followed by -f and a file. Every file-producing run needs a writable directory beside the native input. Use a persistent shared path to keep these products. For a staged File, the parent belongs to the runner and can be read-only or removed after the job. The table on stdout can be returned directly.",
      "baseCommand": [
        "taf-fpocket",
        "fpocket"
      ],
      "inputs": [
        {
          "id": "structure",
          "label": "Structure file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read coordinates and derive the output directory name from the input stem.\nValue: One File with PDB or mmCIF coordinates and the matching .pdb or .cif suffix. The runner passes its staged path.\nIf omitted: Required for a structure analysis.\nConditions: Use one structure. Reusing the same input stem can replace previous results.\nExample: chaperone.pdb",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--file"
          }
        },
        {
          "id": "descriptors",
          "label": "Write descriptor rows to stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-d"
          },
          "doc": "Purpose: Return the whitespace-delimited descriptor table on stdout and write per-pocket side files.\nValue: A switch taking no value.\nIf omitted: Use the regular annotated-structure and summary-file mode.\nConditions: The input parent still needs write access. In the checked fixture this mode wrote 39 side files and omitted the regular info table.\nExample: Enable -d to read the header and the per-pocket rows from captured stdout.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d",
            "long": "--pocket_descr_stdout"
          }
        },
        {
          "id": "write_mode",
          "label": "Structure output format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "d",
                "b",
                "both",
                "p",
                "pdb",
                "m",
                "cif",
                "mmcif"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-w"
          },
          "doc": "Purpose: Select the format of native structure outputs in file mode.\nValue: d follows the input, b/both writes both formats, p/pdb writes PDB and m/cif/mmcif writes mmCIF.\nIf omitted: The native default d follows the input suffix.\nConditions: Inspect the input-sibling result directory.\nExample: b writes both the .pdb and .cif versions of the annotated structure.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--write_mode"
          }
        },
        {
          "id": "min_radius",
          "label": "Minimum sphere radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-m"
          },
          "doc": "Purpose: Exclude smaller alpha spheres.\nValue: A radius in angstroms.\nIf omitted: The native default is 3.4 angstroms.\nConditions: Use a minimum no larger than the maximum.\nExample: 3.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-m",
            "long": "--min_alpha_size"
          }
        },
        {
          "id": "max_radius",
          "label": "Maximum sphere radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-M"
          },
          "doc": "Purpose: Exclude larger alpha spheres.\nValue: A radius in angstroms.\nIf omitted: The native default is 6.2 angstroms.\nConditions: Use a minimum no larger than the maximum.\nExample: 6.0",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--max_alpha_size"
          }
        },
        {
          "id": "min_spheres",
          "label": "Minimum sphere count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-i"
          },
          "doc": "Purpose: Retain groups containing at least this many alpha spheres.\nValue: A count of alpha spheres.\nIf omitted: The native default is 15 spheres.\nConditions: Applies to the submitted structure.\nExample: 18",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--min_spheres_per_pocket"
          }
        },
        {
          "id": "apolar_fraction",
          "label": "Minimum apolar fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-p"
          },
          "doc": "Purpose: Filter groups by the proportion of apolar spheres.\nValue: A fraction from 0 to 1.\nIf omitted: The native default is 0.0.\nConditions: Applies to the submitted structure.\nExample: 0.1",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--min_ratio_apolar_spheres_per_pocket"
          }
        },
        {
          "id": "cluster_distance",
          "label": "Clustering distance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-D"
          },
          "doc": "Purpose: Set the distance threshold used to group vertices.\nValue: A distance in angstroms.\nIf omitted: The native default is 2.4 angstroms.\nConditions: Applies to the submitted structure.\nExample: 2.4",
          "taffish:cli": {
            "origin": "local",
            "short": "-D",
            "long": "--clustering_distance"
          }
        },
        {
          "id": "linkage",
          "label": "Clustering linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "s",
                "m",
                "a",
                "c"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-C"
          },
          "doc": "Purpose: Choose how distances between groups are calculated.\nValue: s = single, m = complete, a = average, c = centroid.\nIf omitted: The native default is s (single linkage).\nConditions: Applies to the submitted structure.\nExample: s",
          "taffish:cli": {
            "origin": "local",
            "short": "-C",
            "long": "--clustering_method"
          }
        },
        {
          "id": "metric",
          "label": "Clustering distance measure",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "e",
                "b"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-e"
          },
          "doc": "Purpose: Choose how distances between vertices are measured.\nValue: e = Euclidean, b = Manhattan.\nIf omitted: The native default is e (Euclidean).\nConditions: Applies to the submitted structure.\nExample: b",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--clustering_distance_measure"
          }
        },
        {
          "id": "apolar_neighbors",
          "label": "Apolar neighbors per sphere",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--number_apol_asph_pocket"
          },
          "doc": "Purpose: Set the minimum number of apolar neighbors used to classify one sphere.\nValue: An integer count of neighboring atoms.\nIf omitted: The native default is 3 neighboring atoms.\nConditions: Use the long spelling. The active short-option reader omits the advertised -A.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--number_apol_asph_pocket"
          }
        },
        {
          "id": "volume_iterations",
          "label": "Volume sampling iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-v"
          },
          "doc": "Purpose: Change how many Monte Carlo samples are used in the volume estimate.\nValue: An integer number of iterations. Results can vary between runs.\nIf omitted: The native default is 300 iterations.\nConditions: Applies to the submitted structure.\nExample: 300",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--iterations_volume_mc"
          }
        },
        {
          "id": "model",
          "label": "Coordinate model",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Read a named MODEL from a multi-model PDB.\nValue: An integer MODEL number present in the input.\nIf omitted: The internal model selector is 0 (no explicit model selection).\nConditions: The supplied model number must exist in this structure.\nExample: 2 selects MODEL 2 in the prepared two-model PDB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--model_number"
          }
        },
        {
          "id": "keep_chains",
          "label": "Retain named chains before detection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain named chains before detection.\nValue: A chain ID or comma-separated chain IDs in one argument.\nIf omitted: Read chains without an explicit keep list.\nConditions: Choose IDs present in the structure. Keep and drop select the same native filter in different modes. Use one filter per run. The upstream guide limits the keep/drop lists to 20 chains.\nExample: A in a structure containing that chain.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k",
            "long": "--keep_chains"
          }
        },
        {
          "id": "drop_chains",
          "label": "Remove named chains before detection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove named chains before detection.\nValue: A chain ID or comma-separated chain IDs in one argument.\nIf omitted: Read chains without an explicit exclusion list.\nConditions: Choose IDs present in the structure. Keep and drop select the same native filter in different modes. Use one filter per run. The upstream guide limits the keep/drop lists to 20 chains.\nExample: I in a structure containing that chain.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c",
            "long": "--drop_chains"
          }
        },
        {
          "id": "ligand",
          "label": "Explicit ligand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Describe a pocket at a named ligand already present in the structure.\nValue: One residue-number:residue-name:chain string.\nIf omitted: No ligand residue is selected.\nConditions: Use an existing ligand. The native parser rejects simultaneous -r and -P.\nExample: 1224:PU8:A in the supplied chaperone fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--custom_ligand"
          }
        },
        {
          "id": "residues",
          "label": "Explicit pocket residues",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-P",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a region from named residues of the input.\nValue: Dot-separated residue-number:insertion-code:chain items. A hyphen denotes an empty insertion code.\nIf omitted: No explicit residue set is selected.\nConditions: Use residues present in the structure. The native parser rejects simultaneous -P and -r.\nExample: 51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A selects the 12 listed protein residues of SITE AC1 in the chaperone fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P",
            "long": "--custom_pocket"
          }
        },
        {
          "id": "explicit_atoms",
          "label": "Contacts in the selected residue set",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-u"
          },
          "doc": "Purpose: Set how many defining atoms of an alpha sphere must belong to the explicit residue set.\nValue: A count from 0 to 4.\nIf omitted: The native setting is 4 atoms.\nConditions: Has meaning with explicit pocket residues.\nExample: 3 with an explicit residue set.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u",
            "long": "--min_n_explicit_pocket"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-F and --fileList appear in native usage but generated no output from a valid two-file list. Process one structure per invocation.",
          "-x/--calculate_interaction_grids and -y/--topology_file are documented for extra grids and Amber topology. The grid/topology combination has no tested output contract in this form.",
          "The documented chain-as-ligand option terminated before producing a usable summary in the indexed image. This form provides no validated binding for that option."
        ],
        "missingOutputs": [
          "The native <stem>_out directory is a sibling of the actual input. Retrieve it directly from the writable shared parent. The form returns both streams."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "structure"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-explicit-site",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "residues"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "ligand"
                    }
                  }
                ]
              }
            },
            "doc": "Choose either an explicit ligand or a set of pocket residues. The release rejects both together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "files",
            "label": "Write annotated structures",
            "doc": "Supply the human chaperone PDB as a File. Choose the shared-path form when keeping input-sibling files. Check the summary and annotated structure in chaperone_out/ beside the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              },
              {
                "input": "descriptors"
              }
            ],
            "common": [
              {
                "input": "structure"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the human chaperone PDB as a File. Choose the shared-path form when keeping input-sibling files. Check the summary and annotated structure in chaperone_out/ beside the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  }
                ]
              },
              {
                "key": "mmcif",
                "doc": "Read the same structure in mmCIF. Its annotated output uses the .cif suffix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.cif"
                    }
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Request both annotated output formats.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "write_mode"
                    },
                    "value": "b"
                  }
                ]
              },
              {
                "key": "radii",
                "doc": "Use explicit radius and count settings from the native file check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_radius"
                    },
                    "value": 3.5
                  },
                  {
                    "ref": {
                      "input": "max_radius"
                    },
                    "value": 6.0
                  },
                  {
                    "ref": {
                      "input": "min_spheres"
                    },
                    "value": 18
                  }
                ]
              },
              {
                "key": "measure",
                "doc": "Use the active apolar-fraction and Manhattan metric controls. This fixture reports no pockets after refinement. The native annotated coordinate file is present and its info table has zero rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "apolar_fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "metric"
                    },
                    "value": "b"
                  }
                ]
              },
              {
                "key": "clustering",
                "doc": "Read chain A with explicit single-linkage, distance, neighboring-atom and volume controls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "keep_chains"
                    },
                    "value": "A"
                  },
                  {
                    "ref": {
                      "input": "linkage"
                    },
                    "value": "s"
                  },
                  {
                    "ref": {
                      "input": "cluster_distance"
                    },
                    "value": 2.4
                  },
                  {
                    "ref": {
                      "input": "apolar_neighbors"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "volume_iterations"
                    },
                    "value": 300
                  }
                ]
              },
              {
                "key": "model-two",
                "doc": "Read the second MODEL record of a two-model PDB prepared from identical chaperone coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "models.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "omit-chain",
                "doc": "Read the supplied kinase structure after excluding its chain I. Inspect the results under kinase_out.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "kinase.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "drop_chains"
                    },
                    "value": "I"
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
                        "input": "structure"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "descriptors"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "table",
            "label": "Return one descriptor row per pocket",
            "doc": "Supply the human chaperone PDB as a File. Read the captured stdout table beginning with cav_id. Also check the persistent input-sibling directory for per-pocket files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              }
            ],
            "common": [
              {
                "input": "structure"
              },
              {
                "input": "descriptors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the human chaperone PDB as a File. Read the captured stdout table beginning with cav_id. Also check the persistent input-sibling directory for per-pocket files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "descriptors"
                    },
                    "value": true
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
                        "input": "structure"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "descriptors"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "known-ligand",
            "label": "Describe a recorded ligand site",
            "doc": "Supply the human chaperone PDB as a File. The chaperone fixture contains PU8 at chain A residue 1224. Supply the matching residue identity to select this mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure"
              },
              {
                "input": "ligand"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              }
            ],
            "common": [
              {
                "input": "structure"
              },
              {
                "input": "ligand"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the human chaperone PDB as a File. The chaperone fixture contains PU8 at chain A residue 1224. Supply the matching residue identity to select this mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "ligand"
                    },
                    "value": "1224:PU8:A"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known-ligand",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "structure"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ligand"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "ligand"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "known-residues",
            "label": "Describe a region named by residues",
            "doc": "Supply the human chaperone PDB as a File. Use the 12 protein residues listed in the input PDB's SITE AC1 record. The reference case returned one pocket. A smaller selection can report no pockets and create no result directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "descriptors"
              }
            ],
            "common": [
              {
                "input": "structure"
              },
              {
                "input": "residues"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the human chaperone PDB as a File. Use the 12 protein residues listed in the input PDB's SITE AC1 record. The reference case returned one pocket. A smaller selection can report no pockets and create no result directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "residues"
                    },
                    "value": "51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A"
                  }
                ]
              },
              {
                "key": "contacts",
                "doc": "Use the same recorded site and a two-contact requirement.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure"
                    },
                    "value": {
                      "class": "File",
                      "location": "chaperone.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "residues"
                    },
                    "value": "51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A"
                  },
                  {
                    "ref": {
                      "input": "explicit_atoms"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known-residues",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "structure"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "residues"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "residues"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "siblings",
            "label": "Input-sibling results",
            "doc": "The parent directory of the supplied structure receives <stem>_out when results are written. In regular mode read <stem>_info.txt, <stem>_out.pdb or .cif, <stem>_pockets.pqr and per-pocket files under pockets/. When filtering removes every pocket the summary can be empty. Some explicit selections produce no directory. Viewer scripts require separate viewer software. With -d the native program still writes per-pocket files beside the input.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#scan-shared",
      "class": "CommandLineTool",
      "label": "Read a structure from a shared path",
      "doc": "Read one PDB or mmCIF through the indexed fpocket program. The default wrapper also forwards a leading -- followed by -f and a file. Every file-producing run needs a writable directory beside the native input. Use a persistent shared path to keep these products. For a staged File, the parent belongs to the runner and can be read-only or removed after the job. The table on stdout can be returned directly.",
      "baseCommand": [
        "taf-fpocket",
        "fpocket"
      ],
      "inputs": [
        {
          "id": "structure_path",
          "label": "Shared structure path",
          "type": "string",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read coordinates and derive the output directory name from the input stem.\nValue: One native path already visible inside the wrapper. A relative path is resolved from the native working directory. The enclosing directory must be writable and persist for retrieval.\nIf omitted: Required for a structure analysis.\nConditions: Use one structure. Reusing the same input stem can replace previous results.\nExample: work/chaperone.pdb",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--file"
          }
        },
        {
          "id": "descriptors",
          "label": "Write descriptor rows to stdout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-d"
          },
          "doc": "Purpose: Return the whitespace-delimited descriptor table on stdout and write per-pocket side files.\nValue: A switch taking no value.\nIf omitted: Use the regular annotated-structure and summary-file mode.\nConditions: The input parent still needs write access. In the checked fixture this mode wrote 39 side files and omitted the regular info table.\nExample: Enable -d to read the header and the per-pocket rows from captured stdout.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d",
            "long": "--pocket_descr_stdout"
          }
        },
        {
          "id": "write_mode",
          "label": "Structure output format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "d",
                "b",
                "both",
                "p",
                "pdb",
                "m",
                "cif",
                "mmcif"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-w"
          },
          "doc": "Purpose: Select the format of native structure outputs in file mode.\nValue: d follows the input, b/both writes both formats, p/pdb writes PDB and m/cif/mmcif writes mmCIF.\nIf omitted: The native default d follows the input suffix.\nConditions: Inspect the input-sibling result directory.\nExample: b writes both the .pdb and .cif versions of the annotated structure.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--write_mode"
          }
        },
        {
          "id": "min_radius",
          "label": "Minimum sphere radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-m"
          },
          "doc": "Purpose: Exclude smaller alpha spheres.\nValue: A radius in angstroms.\nIf omitted: The native default is 3.4 angstroms.\nConditions: Use a minimum no larger than the maximum.\nExample: 3.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-m",
            "long": "--min_alpha_size"
          }
        },
        {
          "id": "max_radius",
          "label": "Maximum sphere radius",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-M"
          },
          "doc": "Purpose: Exclude larger alpha spheres.\nValue: A radius in angstroms.\nIf omitted: The native default is 6.2 angstroms.\nConditions: Use a minimum no larger than the maximum.\nExample: 6.0",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--max_alpha_size"
          }
        },
        {
          "id": "min_spheres",
          "label": "Minimum sphere count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-i"
          },
          "doc": "Purpose: Retain groups containing at least this many alpha spheres.\nValue: A count of alpha spheres.\nIf omitted: The native default is 15 spheres.\nConditions: Applies to the submitted structure.\nExample: 18",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--min_spheres_per_pocket"
          }
        },
        {
          "id": "apolar_fraction",
          "label": "Minimum apolar fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-p"
          },
          "doc": "Purpose: Filter groups by the proportion of apolar spheres.\nValue: A fraction from 0 to 1.\nIf omitted: The native default is 0.0.\nConditions: Applies to the submitted structure.\nExample: 0.1",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--min_ratio_apolar_spheres_per_pocket"
          }
        },
        {
          "id": "cluster_distance",
          "label": "Clustering distance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-D"
          },
          "doc": "Purpose: Set the distance threshold used to group vertices.\nValue: A distance in angstroms.\nIf omitted: The native default is 2.4 angstroms.\nConditions: Applies to the submitted structure.\nExample: 2.4",
          "taffish:cli": {
            "origin": "local",
            "short": "-D",
            "long": "--clustering_distance"
          }
        },
        {
          "id": "linkage",
          "label": "Clustering linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "s",
                "m",
                "a",
                "c"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-C"
          },
          "doc": "Purpose: Choose how distances between groups are calculated.\nValue: s = single, m = complete, a = average, c = centroid.\nIf omitted: The native default is s (single linkage).\nConditions: Applies to the submitted structure.\nExample: s",
          "taffish:cli": {
            "origin": "local",
            "short": "-C",
            "long": "--clustering_method"
          }
        },
        {
          "id": "metric",
          "label": "Clustering distance measure",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "e",
                "b"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-e"
          },
          "doc": "Purpose: Choose how distances between vertices are measured.\nValue: e = Euclidean, b = Manhattan.\nIf omitted: The native default is e (Euclidean).\nConditions: Applies to the submitted structure.\nExample: b",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--clustering_distance_measure"
          }
        },
        {
          "id": "apolar_neighbors",
          "label": "Apolar neighbors per sphere",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--number_apol_asph_pocket"
          },
          "doc": "Purpose: Set the minimum number of apolar neighbors used to classify one sphere.\nValue: An integer count of neighboring atoms.\nIf omitted: The native default is 3 neighboring atoms.\nConditions: Use the long spelling. The active short-option reader omits the advertised -A.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--number_apol_asph_pocket"
          }
        },
        {
          "id": "volume_iterations",
          "label": "Volume sampling iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-v"
          },
          "doc": "Purpose: Change how many Monte Carlo samples are used in the volume estimate.\nValue: An integer number of iterations. Results can vary between runs.\nIf omitted: The native default is 300 iterations.\nConditions: Applies to the submitted structure.\nExample: 300",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--iterations_volume_mc"
          }
        },
        {
          "id": "model",
          "label": "Coordinate model",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-l"
          },
          "doc": "Purpose: Read a named MODEL from a multi-model PDB.\nValue: An integer MODEL number present in the input.\nIf omitted: The internal model selector is 0 (no explicit model selection).\nConditions: The supplied model number must exist in this structure.\nExample: 2 selects MODEL 2 in the prepared two-model PDB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--model_number"
          }
        },
        {
          "id": "keep_chains",
          "label": "Retain named chains before detection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-k",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain named chains before detection.\nValue: A chain ID or comma-separated chain IDs in one argument.\nIf omitted: Read chains without an explicit keep list.\nConditions: Choose IDs present in the structure. Keep and drop select the same native filter in different modes. Use one filter per run. The upstream guide limits the keep/drop lists to 20 chains.\nExample: A in a structure containing that chain.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k",
            "long": "--keep_chains"
          }
        },
        {
          "id": "drop_chains",
          "label": "Remove named chains before detection",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove named chains before detection.\nValue: A chain ID or comma-separated chain IDs in one argument.\nIf omitted: Read chains without an explicit exclusion list.\nConditions: Choose IDs present in the structure. Keep and drop select the same native filter in different modes. Use one filter per run. The upstream guide limits the keep/drop lists to 20 chains.\nExample: I in a structure containing that chain.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c",
            "long": "--drop_chains"
          }
        },
        {
          "id": "ligand",
          "label": "Explicit ligand",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Describe a pocket at a named ligand already present in the structure.\nValue: One residue-number:residue-name:chain string.\nIf omitted: No ligand residue is selected.\nConditions: Use an existing ligand. The native parser rejects simultaneous -r and -P.\nExample: 1224:PU8:A in the supplied chaperone fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--custom_ligand"
          }
        },
        {
          "id": "residues",
          "label": "Explicit pocket residues",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-P",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a region from named residues of the input.\nValue: Dot-separated residue-number:insertion-code:chain items. A hyphen denotes an empty insertion code.\nIf omitted: No explicit residue set is selected.\nConditions: Use residues present in the structure. The native parser rejects simultaneous -P and -r.\nExample: 51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A selects the 12 listed protein residues of SITE AC1 in the chaperone fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P",
            "long": "--custom_pocket"
          }
        },
        {
          "id": "explicit_atoms",
          "label": "Contacts in the selected residue set",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-u"
          },
          "doc": "Purpose: Set how many defining atoms of an alpha sphere must belong to the explicit residue set.\nValue: A count from 0 to 4.\nIf omitted: The native setting is 4 atoms.\nConditions: Has meaning with explicit pocket residues.\nExample: 3 with an explicit residue set.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u",
            "long": "--min_n_explicit_pocket"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "structure_results",
          "label": "Structure result directories",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "doc": "From a clean working directory collect native result directories at the job root or one level down. For an absolute shared input elsewhere, retrieve its sibling directory directly. Existing *_out directories can also match.",
          "outputBinding": {
            "glob": [
              "*_out",
              "*/*_out"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-F and --fileList appear in native usage but generated no output from a valid two-file list. Process one structure per invocation.",
          "-x/--calculate_interaction_grids and -y/--topology_file are documented for extra grids and Amber topology. The grid/topology combination has no tested output contract in this form.",
          "The documented chain-as-ligand option terminated before producing a usable summary in the indexed image. This form provides no validated binding for that option."
        ],
        "missingOutputs": [
          "From a clean working directory collect native result directories at the job root or one level down. For an absolute shared input elsewhere, retrieve its sibling directory directly. Existing *_out directories can also match."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "structure_path"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-explicit-site",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "residues"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "ligand"
                    }
                  }
                ]
              }
            },
            "doc": "Choose either an explicit ligand or a set of pocket residues. The release rejects both together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "files",
            "label": "Write annotated structures",
            "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Choose the shared-path form when keeping input-sibling files. Check the summary and annotated structure in chaperone_out/ beside the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure_path"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              },
              {
                "input": "descriptors"
              }
            ],
            "common": [
              {
                "input": "structure_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Choose the shared-path form when keeping input-sibling files. Check the summary and annotated structure in chaperone_out/ beside the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  }
                ]
              },
              {
                "key": "mmcif",
                "doc": "Read the same structure in mmCIF. Its annotated output uses the .cif suffix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.cif"
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Request both annotated output formats.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "write_mode"
                    },
                    "value": "b"
                  }
                ]
              },
              {
                "key": "radii",
                "doc": "Use explicit radius and count settings from the native file check.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "min_radius"
                    },
                    "value": 3.5
                  },
                  {
                    "ref": {
                      "input": "max_radius"
                    },
                    "value": 6.0
                  },
                  {
                    "ref": {
                      "input": "min_spheres"
                    },
                    "value": 18
                  }
                ]
              },
              {
                "key": "measure",
                "doc": "Use the active apolar-fraction and Manhattan metric controls. This fixture reports no pockets after refinement. The native annotated coordinate file is present and its info table has zero rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "apolar_fraction"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "metric"
                    },
                    "value": "b"
                  }
                ]
              },
              {
                "key": "clustering",
                "doc": "Read chain A with explicit single-linkage, distance, neighboring-atom and volume controls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "keep_chains"
                    },
                    "value": "A"
                  },
                  {
                    "ref": {
                      "input": "linkage"
                    },
                    "value": "s"
                  },
                  {
                    "ref": {
                      "input": "cluster_distance"
                    },
                    "value": 2.4
                  },
                  {
                    "ref": {
                      "input": "apolar_neighbors"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "volume_iterations"
                    },
                    "value": 300
                  }
                ]
              },
              {
                "key": "model-two",
                "doc": "Read the second MODEL record of a two-model PDB prepared from identical chaperone coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/models.pdb"
                  },
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "omit-chain",
                "doc": "Read the supplied kinase structure after excluding its chain I. Inspect the results under kinase_out.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/kinase.pdb"
                  },
                  {
                    "ref": {
                      "input": "drop_chains"
                    },
                    "value": "I"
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
                            "input": "structure_path"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "structure_path"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "descriptors"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "table",
            "label": "Return one descriptor row per pocket",
            "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Read the captured stdout table beginning with cav_id. Also check the persistent input-sibling directory for per-pocket files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure_path"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "min_radius"
              },
              {
                "input": "max_radius"
              },
              {
                "input": "min_spheres"
              },
              {
                "input": "apolar_fraction"
              },
              {
                "input": "cluster_distance"
              },
              {
                "input": "linkage"
              },
              {
                "input": "metric"
              },
              {
                "input": "apolar_neighbors"
              },
              {
                "input": "volume_iterations"
              },
              {
                "input": "model"
              },
              {
                "input": "keep_chains"
              },
              {
                "input": "drop_chains"
              },
              {
                "input": "ligand"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              }
            ],
            "common": [
              {
                "input": "structure_path"
              },
              {
                "input": "descriptors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Read the captured stdout table beginning with cav_id. Also check the persistent input-sibling directory for per-pocket files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "descriptors"
                    },
                    "value": true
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
                            "input": "structure_path"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "structure_path"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "descriptors"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "known-ligand",
            "label": "Describe a recorded ligand site",
            "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. The chaperone fixture contains PU8 at chain A residue 1224. Supply the matching residue identity to select this mode.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure_path"
              },
              {
                "input": "ligand"
              },
              {
                "input": "descriptors"
              },
              {
                "input": "write_mode"
              }
            ],
            "common": [
              {
                "input": "structure_path"
              },
              {
                "input": "ligand"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. The chaperone fixture contains PU8 at chain A residue 1224. Supply the matching residue identity to select this mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "ligand"
                    },
                    "value": "1224:PU8:A"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known-ligand",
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
                            "input": "structure_path"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "structure_path"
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
                            "input": "ligand"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "ligand"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "known-residues",
            "label": "Describe a region named by residues",
            "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Use the 12 protein residues listed in the input PDB's SITE AC1 record. The reference case returned one pocket. A smaller selection can report no pockets and create no result directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "structure_path"
              },
              {
                "input": "residues"
              },
              {
                "input": "explicit_atoms"
              },
              {
                "input": "write_mode"
              },
              {
                "input": "descriptors"
              }
            ],
            "common": [
              {
                "input": "structure_path"
              },
              {
                "input": "residues"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make work/ containing chaperone.pdb visible in the native job directory or supply your own mounted absolute path. Use the 12 protein residues listed in the input PDB's SITE AC1 record. The reference case returned one pocket. A smaller selection can report no pockets and create no result directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "residues"
                    },
                    "value": "51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A"
                  }
                ]
              },
              {
                "key": "contacts",
                "doc": "Use the same recorded site and a two-contact requirement.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "structure_path"
                    },
                    "value": "work/chaperone.pdb"
                  },
                  {
                    "ref": {
                      "input": "residues"
                    },
                    "value": "51:-:A.52:-:A.55:-:A.93:-:A.98:-:A.103:-:A.107:-:A.111:-:A.138:-:A.139:-:A.162:-:A.184:-:A"
                  },
                  {
                    "ref": {
                      "input": "explicit_atoms"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-known-residues",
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
                            "input": "structure_path"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "structure_path"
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
                            "input": "residues"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "residues"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "siblings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "File mode prints progress and input diagnostics. Descriptor mode writes a header and one whitespace-delimited row per reported pocket.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read native diagnostics here and on stdout. An input error can leave the process exit status at zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          },
          {
            "key": "siblings",
            "label": "Input-sibling results",
            "doc": "The parent directory of the supplied structure receives <stem>_out when results are written. In regular mode read <stem>_info.txt, <stem>_out.pdb or .cif, <stem>_pockets.pqr and per-pocket files under pockets/. When filtering removes every pocket the summary can be empty. Some explicit selections produce no directory. Viewer scripts require separate viewer software. With -d the native program still writes per-pocket files beside the input.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/fparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/fpmain.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/doc/GETTINGSTARTED.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/cif/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/pdb-stdout/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/recorded-site/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/site-01/two-residue-control/stdout",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/chains-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#md-list",
      "class": "CommandLineTool",
      "label": "Analyze an ordered list of structures",
      "doc": "Use pre-aligned frames in the same coordinate system. Discovery produces frequency and density maps. Supplying a selected-region PDB changes the operation to per-frame characterization. Use the same frame coordinates for both stages.",
      "baseCommand": [
        "taf-fpocket",
        "mdpocket"
      ],
      "inputs": [
        {
          "id": "snapshots",
          "label": "Ordered PDB list path",
          "type": "string",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the named structures in frame order.\nValue: A short native path to a text file containing one PDB path per line, in time order.\nIf omitted: Required in list mode.\nConditions: Place the list and its referenced structures in mounted storage. Use frame paths without embedded whitespace. Relative paths inside the list resolve from the native working directory. Use pre-aligned, consistently named atoms.\nExample: ordered.txt listing frames/frame2.pdb then frames/frame10.pdb.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L",
            "long": "--pdb_list"
          }
        },
        {
          "id": "region",
          "label": "Selected region coordinate path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Switch to characterization of a chosen set of grid points.\nValue: A short native path to a prepared PDB containing the desired subset of grid-point coordinates from a discovery map.\nIf omitted: Compute the discovery maps.\nConditions: Coordinates must match the aligned frames. An empty model or zero measurements can occur for a region.\nExample: region.pdb containing selected ATOM records from the frequency-isosurface PDB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--selected_pocket"
          }
        },
        {
          "id": "prefix",
          "label": "Output filename prefix",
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
          "doc": "Purpose: Change the common stem of the generated result files.\nValue: A nonempty filename stem. Use a simple job-local name for collection.\nIf omitted: Use the built-in mdpout filenames.\nConditions: With an explicit prefix the two DX filenames end in _freq.dx and _dens.dx. The built-in names end in _freq_grid.dx and _dens_grid.dx.\nExample: motion",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_prefix"
          }
        },
        {
          "id": "score",
          "label": "Weight the discovery map by score",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-S"
          },
          "doc": "Purpose: Use the pocket score as a weight when accumulating the discovery map.\nValue: A switch taking no value.\nIf omitted: Accumulate the ordinary unweighted map.\nConditions: Use the short spelling in discovery mode. The long spelling has different argument handling.\nExample: Enable -S when writing a score-weighted discovery map.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Open the diagnostic stream for plugin, topology and filesystem messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "grids",
          "label": "Discovery grids",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Frequency and density OpenDX grids. The job-local discovery run produces both.",
          "outputBinding": {
            "glob": [
              "*_freq_grid.dx",
              "*_dens_grid.dx",
              "*_freq.dx",
              "*_dens.dx"
            ]
          }
        },
        {
          "id": "surfaces",
          "label": "Isosurface and atom-density coordinates",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Discovery frequency and density isosurfaces plus the atom-density PDB.",
          "outputBinding": {
            "glob": [
              "*_freq_iso_0_5.pdb",
              "*_dens_iso_8.pdb",
              "*_all_atom_pdensities.pdb"
            ]
          }
        },
        {
          "id": "region_products",
          "label": "Selected-region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Characterization writes the frame descriptor table and two PDB files. The number of atoms in a model can be zero.",
          "outputBinding": {
            "glob": [
              "*_descriptors.txt",
              "*_mdpocket.pdb",
              "*_mdpocket_atoms.pdb"
            ]
          }
        },
        {
          "id": "timing",
          "label": "Native timing file",
          "type": [
            "null",
            "File"
          ],
          "doc": "The discovery run also writes time.txt in its working directory.",
          "outputBinding": {
            "glob": "time.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Open the diagnostic stream for plugin, topology and filesystem messages."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "These forms bind the native paths as strings. Place the files in the working directory before execution, or mount them under short native paths. An invocation with a runner-generated staged list path did not finish within the recorded time limit.",
          "The help lists NetCDF. Both upstream NetCDF registration branches are commented out. DCD has native product evidence, other listed plugins have source-level evidence only.",
          "Energy characterization takes a separate Amber topology (-P), format (-T prmtop) and -x. The optional energy files were not validated with a matching force field.",
          "Advanced inherited fpocket parameters need the correct native parser and option order. -a/--output_all_snapshots has no active handler here. Use the short -S for weighted maps. The registered long scoring option expects an argument."
        ],
        "missingOutputs": [
          "CWL collects matching files at the job root. Retrieve nested or external destinations at the actual path you supplied.",
          "Optional energy grids and other advanced-mode files are outside the two ordinary output sets."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "snapshots"
              },
              {
                "input": "region"
              },
              {
                "input": "prefix"
              },
              {
                "input": "score"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "maps",
            "label": "Generate frequency and density maps",
            "doc": "Place ordered.txt and the two frames it references in the native working directory before running. Read the two DX files and the isosurface PDBs in the job output. Omit the selected region for this task.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "snapshots"
              },
              {
                "input": "prefix"
              },
              {
                "input": "score"
              },
              {
                "input": "region"
              }
            ],
            "common": [
              {
                "input": "snapshots"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place ordered.txt and the two frames it references in the native working directory before running. Read the two DX files and the isosurface PDBs in the job output. Omit the selected region for this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "snapshots"
                    },
                    "value": "ordered.txt"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Name the job-local grid products motion_freq.dx and motion_dens.dx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "snapshots"
                    },
                    "value": "ordered.txt"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "motion"
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Write discovery maps using the short scoring switch.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "snapshots"
                    },
                    "value": "ordered.txt"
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
                "key": "select-maps",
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
                            "input": "snapshots"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "snapshots"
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
                          "input": "region"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "grids",
              "surfaces",
              "timing"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "characterize",
            "label": "Describe each frame in a selected region",
            "doc": "Place ordered.txt and the two frames it references in the native working directory before running. Supply the region from the preceding discovery map. Read one descriptor row per processed frame and inspect the two PDB outputs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "snapshots"
              },
              {
                "input": "region"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "snapshots"
              },
              {
                "input": "region"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place ordered.txt and the two frames it references in the native working directory before running. Supply the region from the preceding discovery map. Read one descriptor row per processed frame and inspect the two PDB outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "snapshots"
                    },
                    "value": "ordered.txt"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "region.pdb"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the three selected-region outputs under the prefix part.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "snapshots"
                    },
                    "value": "ordered.txt"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "region.pdb"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "part"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-characterize",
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
                            "input": "snapshots"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "snapshots"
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
                            "input": "region"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "region"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "region_products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Open the diagnostic stream for plugin, topology and filesystem messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "grids",
            "label": "Discovery grids",
            "doc": "Frequency and density OpenDX grids. The job-local discovery run produces both.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "surfaces",
            "label": "Isosurface and atom-density coordinates",
            "doc": "Discovery frequency and density isosurfaces plus the atom-density PDB.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "region_products",
            "label": "Selected-region files",
            "doc": "Characterization writes the frame descriptor table and two PDB files. The number of atoms in a model can be zero.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "timing",
            "label": "Timing side file",
            "doc": "Read time.txt at the job root after discovery.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#md-trajectory",
      "class": "CommandLineTool",
      "label": "Analyze a trajectory file",
      "doc": "Use pre-aligned frames in the same coordinate system. Discovery produces frequency and density maps. Supplying a selected-region PDB changes the operation to per-frame characterization. Use the same frame coordinates for both stages.",
      "baseCommand": [
        "taf-fpocket",
        "mdpocket"
      ],
      "inputs": [
        {
          "id": "trajectory",
          "label": "Coordinate trajectory path",
          "type": "string",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read multiple frames from one trajectory.\nValue: A short native path to a trajectory using the selected plugin's format. Stage it before invoking the form.\nIf omitted: Required in trajectory mode.\nConditions: The atom count and order must match the coordinate PDB.\nExample: frames.dcd",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--trajectory_file"
          }
        },
        {
          "id": "format",
          "label": "Trajectory reader",
          "type": {
            "type": "enum",
            "symbols": [
              "dcd",
              "crd",
              "crdbox",
              "dtr",
              "trr",
              "xtc"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-O"
          },
          "doc": "Purpose: Select the plugin that decodes the trajectory.\nValue: dcd = DCD, crd/crdbox = Amber coordinates without/with box, dtr = DESRES, trr/xtc = GROMACS.\nIf omitted: Required in trajectory mode.\nConditions: DCD was checked on two frames. For multi-file formats, provide all companion files in the reader's expected layout.\nExample: dcd for frames.dcd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-O",
            "long": "--trajectory_format"
          }
        },
        {
          "id": "reference",
          "label": "Reference coordinate PDB path",
          "type": "string",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Provide the atom identities and order for trajectory coordinates.\nValue: A short native path to the previously staged PDB matching the submitted trajectory.\nIf omitted: Required in trajectory mode.\nConditions: The force-field topology used by advanced energy calculations has a distinct option.\nExample: frame2.pdb with atoms in the same order as frames.dcd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "region",
          "label": "Selected region coordinate path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Switch to characterization of a chosen set of grid points.\nValue: A short native path to a prepared PDB containing the desired subset of grid-point coordinates from a discovery map.\nIf omitted: Compute the discovery maps.\nConditions: Coordinates must match the aligned frames. An empty model or zero measurements can occur for a region.\nExample: region.pdb containing selected ATOM records from the frequency-isosurface PDB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--selected_pocket"
          }
        },
        {
          "id": "prefix",
          "label": "Output filename prefix",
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
          "doc": "Purpose: Change the common stem of the generated result files.\nValue: A nonempty filename stem. Use a simple job-local name for collection.\nIf omitted: Use the built-in mdpout filenames.\nConditions: With an explicit prefix the two DX filenames end in _freq.dx and _dens.dx. The built-in names end in _freq_grid.dx and _dens_grid.dx.\nExample: motion",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_prefix"
          }
        },
        {
          "id": "score",
          "label": "Weight the discovery map by score",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-S"
          },
          "doc": "Purpose: Use the pocket score as a weight when accumulating the discovery map.\nValue: A switch taking no value.\nIf omitted: Accumulate the ordinary unweighted map.\nConditions: Use the short spelling in discovery mode. The long spelling has different argument handling.\nExample: Enable -S when writing a score-weighted discovery map.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Open the diagnostic stream for plugin, topology and filesystem messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "grids",
          "label": "Discovery grids",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Frequency and density OpenDX grids. The job-local discovery run produces both.",
          "outputBinding": {
            "glob": [
              "*_freq_grid.dx",
              "*_dens_grid.dx",
              "*_freq.dx",
              "*_dens.dx"
            ]
          }
        },
        {
          "id": "surfaces",
          "label": "Isosurface and atom-density coordinates",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Discovery frequency and density isosurfaces plus the atom-density PDB.",
          "outputBinding": {
            "glob": [
              "*_freq_iso_0_5.pdb",
              "*_dens_iso_8.pdb",
              "*_all_atom_pdensities.pdb"
            ]
          }
        },
        {
          "id": "region_products",
          "label": "Selected-region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Characterization writes the frame descriptor table and two PDB files. The number of atoms in a model can be zero.",
          "outputBinding": {
            "glob": [
              "*_descriptors.txt",
              "*_mdpocket.pdb",
              "*_mdpocket_atoms.pdb"
            ]
          }
        },
        {
          "id": "timing",
          "label": "Native timing file",
          "type": [
            "null",
            "File"
          ],
          "doc": "The discovery run also writes time.txt in its working directory.",
          "outputBinding": {
            "glob": "time.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Open the diagnostic stream for plugin, topology and filesystem messages."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "These forms bind the native paths as strings. Place the files in the working directory before execution, or mount them under short native paths. An invocation with a runner-generated staged list path did not finish within the recorded time limit.",
          "The help lists NetCDF. Both upstream NetCDF registration branches are commented out. DCD has native product evidence, other listed plugins have source-level evidence only.",
          "Energy characterization takes a separate Amber topology (-P), format (-T prmtop) and -x. The optional energy files were not validated with a matching force field.",
          "Advanced inherited fpocket parameters need the correct native parser and option order. -a/--output_all_snapshots has no active handler here. Use the short -S for weighted maps. The registered long scoring option expects an argument."
        ],
        "missingOutputs": [
          "CWL collects matching files at the job root. Retrieve nested or external destinations at the actual path you supplied.",
          "Optional energy grids and other advanced-mode files are outside the two ordinary output sets."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "trajectory"
              },
              {
                "input": "format"
              },
              {
                "input": "reference"
              },
              {
                "input": "region"
              },
              {
                "input": "prefix"
              },
              {
                "input": "score"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "maps",
            "label": "Generate frequency and density maps",
            "doc": "Place frames.dcd and its matching coordinate file frame2.pdb in the native working directory before running. Read the two DX files and the isosurface PDBs in the job output. Omit the selected region for this task.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "trajectory"
              },
              {
                "input": "format"
              },
              {
                "input": "reference"
              },
              {
                "input": "prefix"
              },
              {
                "input": "score"
              },
              {
                "input": "region"
              }
            ],
            "common": [
              {
                "input": "trajectory"
              },
              {
                "input": "format"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place frames.dcd and its matching coordinate file frame2.pdb in the native working directory before running. Read the two DX files and the isosurface PDBs in the job output. Omit the selected region for this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trajectory"
                    },
                    "value": "frames.dcd"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "dcd"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "frame2.pdb"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Name the job-local grid products motion_freq.dx and motion_dens.dx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trajectory"
                    },
                    "value": "frames.dcd"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "dcd"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "frame2.pdb"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "motion"
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Write discovery maps using the short scoring switch.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trajectory"
                    },
                    "value": "frames.dcd"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "dcd"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "frame2.pdb"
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
                "key": "select-maps",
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
                            "input": "trajectory"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "trajectory"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "format"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reference"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reference"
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
                          "input": "region"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "grids",
              "surfaces",
              "timing"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "characterize",
            "label": "Describe each frame in a selected region",
            "doc": "Place frames.dcd and its matching coordinate file frame2.pdb in the native working directory before running. Supply the region from the preceding discovery map. Read one descriptor row per processed frame and inspect the two PDB outputs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "trajectory"
              },
              {
                "input": "format"
              },
              {
                "input": "reference"
              },
              {
                "input": "region"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "trajectory"
              },
              {
                "input": "format"
              },
              {
                "input": "reference"
              },
              {
                "input": "region"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place frames.dcd and its matching coordinate file frame2.pdb in the native working directory before running. Supply the region from the preceding discovery map. Read one descriptor row per processed frame and inspect the two PDB outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trajectory"
                    },
                    "value": "frames.dcd"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "dcd"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "frame2.pdb"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "region.pdb"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the three selected-region outputs under the prefix part.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "trajectory"
                    },
                    "value": "frames.dcd"
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "dcd"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "frame2.pdb"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "region.pdb"
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "part"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-characterize",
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
                            "input": "trajectory"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "trajectory"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "format"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reference"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reference"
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
                            "input": "region"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "region"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "region_products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the number of structures or plugin and per-frame progress here. An input error can also print usage to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Open the diagnostic stream for plugin, topology and filesystem messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "grids",
            "label": "Discovery grids",
            "doc": "Frequency and density OpenDX grids. The job-local discovery run produces both.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "surfaces",
            "label": "Isosurface and atom-density coordinates",
            "doc": "Discovery frequency and density isosurfaces plus the atom-density PDB.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "region_products",
            "label": "Selected-region files",
            "doc": "Characterization writes the frame descriptor table and two PDB files. The number of atoms in a model can be zero.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "timing",
            "label": "Timing side file",
            "doc": "Read time.txt at the job root after discovery.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/mdparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpbase.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/mdpout.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#known-ligands",
      "class": "CommandLineTool",
      "label": "Compare structures with known ligands",
      "doc": "Read one PDB path and ligand residue code per row. Dpocket reads its arguments twice. The literal separator in this form preserves the order of its own options. Placing the distance and filename flags together without it can print usage or create files named -d_*.txt.",
      "baseCommand": [
        "taf-fpocket",
        "dpocket",
        "--"
      ],
      "inputs": [
        {
          "id": "complexes",
          "label": "Structures and ligand codes",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the structures to compare and the ligand present in each.\nValue: One tab-separated text File. Each line has PDB path, then its three-letter ligand residue name.\nIf omitted: Required.\nConditions: Use paths visible to the native program. A relative entry is read from its working directory. The list reader splits on whitespace. Use structure paths without embedded whitespace. The runner stages the list itself. Provide its named structures through a shared mount or prepare their paths separately. The parent of each referenced structure must be writable.\nExample: complexes.tsv containing a kinase PDB path, a tab and ATP.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "first",
          "label": "Sphere-contact definition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-e"
          },
          "doc": "Purpose: Select atoms contacted by alpha spheres near the ligand.\nValue: A switch taking no value.\nIf omitted: The built-in definition is the first method.\nConditions: Both method flags reset the native distance. This form sends the selected distance afterwards. If both flags are supplied the later -E selects the second method.\nExample: Enable -e to select this definition.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "second",
          "label": "Ligand-neighbor definition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-E"
          },
          "doc": "Purpose: Select nearby protein atoms using distance from ligand atoms.\nValue: A switch taking no value.\nIf omitted: The built-in definition is the first method.\nConditions: Both method flags reset the native distance. This form sends the selected distance afterwards. If both flags are supplied the later -E selects the second method.\nExample: Enable -E to select this definition.",
          "taffish:cli": {
            "origin": "local",
            "short": "-E"
          }
        },
        {
          "id": "distance",
          "label": "Interface distance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the distance used by the chosen definition.\nValue: An unsigned distance in angstroms.\nIf omitted: The native criterion is 4.0 angstroms.\nConditions: Supply an ordinary unsigned decimal. The distance follows the selected method flag in the Dpocket form.\nExample: 4.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "prefix",
          "label": "Comparison table prefix",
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
          "doc": "Purpose: Name the three output tables as a group.\nValue: One filename stem or filename with an extension. The native code removes the last extension before adding suffixes.\nIf omitted: Write dpout_explicitp.txt, dpout_fpocketp.txt and dpout_fpocketnp.txt.\nConditions: Use a writable job-local name for automatic collection.\nExample: checked.txt gives checked_exp.txt, checked_fp.txt and checked_fpn.txt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress, ignored-option messages and input diagnostics. Successful use also creates three result tables.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Check for unreadable inputs, runtime errors and output-path problems.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "explicit",
          "label": "Known-site descriptor table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Descriptors of the site defined by the known ligand.",
          "outputBinding": {
            "glob": [
              "dpout_explicitp.txt",
              "*_exp.txt"
            ]
          }
        },
        {
          "id": "matching",
          "label": "Matching predicted sites",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Predicted sites classified as corresponding to the known site.",
          "outputBinding": {
            "glob": [
              "dpout_fpocketp.txt",
              "*_fp.txt"
            ]
          }
        },
        {
          "id": "other",
          "label": "Other predicted sites",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Predicted sites classified outside that group.",
          "outputBinding": {
            "glob": [
              "dpout_fpocketnp.txt",
              "*_fpn.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read progress, ignored-option messages and input diagnostics. Successful use also creates three result tables."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check for unreadable inputs, runtime errors and output-path problems."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Shared fpocket search options are outside this dedicated Dpocket form. Its separator stops the earlier fpocket option reader."
        ],
        "missingOutputs": [
          "CWL collects matching files at the job root. Retrieve nested or external destinations at the actual path you supplied.",
          "Dpocket also writes fpocket output next to the PDB paths read from the list. Keep their parent writable."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "complexes"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "distance"
              },
              {
                "input": "prefix"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "unsigned-distance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "distance"
              },
              "value": 0
            },
            "doc": "The distance parser expects an unsigned value.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "distance"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Compare with a known ligand",
            "doc": "Prepare a two-column list with the kinase coordinate file and ATP. The three job-local tables separate the explicit site, matching predictions and other predictions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "complexes"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "distance"
              },
              {
                "input": "prefix"
              }
            ],
            "common": [
              {
                "input": "complexes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a two-column list with the kinase coordinate file and ATP. The three job-local tables separate the explicit site, matching predictions and other predictions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "complexes"
                    },
                    "value": {
                      "class": "File",
                      "location": "complexes.tsv"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Use the verified second definition, a 4.5 angstrom criterion and three named tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "complexes"
                    },
                    "value": {
                      "class": "File",
                      "location": "complexes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 4.5
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "checked.txt"
                  }
                ]
              },
              {
                "key": "first-method",
                "doc": "Select the default sphere-contact definition explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "complexes"
                    },
                    "value": {
                      "class": "File",
                      "location": "complexes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "first"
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
              "explicit",
              "matching",
              "other",
              "side"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress, ignored-option messages and input diagnostics. Successful use also creates three result tables.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check for unreadable inputs, runtime errors and output-path problems.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "explicit",
            "label": "Known-site descriptor table",
            "doc": "Descriptors of the site defined by the known ligand. Inspect the header and the structure and ligand identifiers.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "matching",
            "label": "Matching predicted sites",
            "doc": "Predicted sites classified as corresponding to the known site. Inspect the header and the structure and ligand identifiers.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "other",
            "label": "Other predicted sites",
            "doc": "Predicted sites classified outside that group. Inspect the header and the structure and ligand identifiers.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "side",
            "label": "Input-sibling files",
            "doc": "For each input structure inspect its native <stem>_out directory at the referenced path.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/dparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/dpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/delimiter-01/delimited/argv.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#paired",
      "class": "CommandLineTool",
      "label": "Compare apo and holo structures",
      "doc": "Read paired structures and evaluate the detected sites against the ligand in the holo structure. Use the default form for stats_p.txt and stats_g.txt. To name either output use the named form and give the default basename for any output you want to keep unchanged.",
      "baseCommand": [
        "taf-fpocket",
        "tpocket"
      ],
      "inputs": [
        {
          "id": "pairs",
          "label": "Apo/holo structure pairs",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the apo and holo coordinates and the ligand name for each pair.\nValue: One tab-separated text File with three columns per row in the order apo PDB, holo PDB, three-letter ligand code.\nIf omitted: Required.\nConditions: Use paths visible to the native program. A relative entry is read from its working directory. The list reader splits on whitespace. Use structure paths without embedded whitespace. The runner stages the list itself. Provide its named structures through a shared mount or prepare their paths separately. The ligand must occur in the holo PDB.\nExample: pairs.tsv containing an apo PDB path, a holo kinase PDB path and ATP.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "distance",
          "label": "Interface distance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the distance criterion used for evaluation of the structural pairs.\nValue: An unsigned distance in angstroms.\nIf omitted: The native criterion is 4.0 angstroms.\nConditions: Supply an ordinary unsigned decimal. The distance follows the selected method flag in the Dpocket form.\nExample: 4.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "keep",
          "label": "Keep native pocket files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-k"
          },
          "doc": "Purpose: Retain the underlying fpocket products for inspection.\nValue: A switch taking no value.\nIf omitted: Keep the two evaluation tables without requesting extra native files.\nConditions: Use a writable parent for each referenced structure. Here -k is the Tpocket output switch.\nExample: Enable -k to retain the native pocket files.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and input diagnostics here. The two reports are separate named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Check for missing structures and filesystem errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "detail_report",
          "label": "Per-pair table",
          "type": "File",
          "doc": "The per-pair report begins with LIG, COMPLEXE and APO.",
          "outputBinding": {
            "glob": "stats_p.txt"
          }
        },
        {
          "id": "overall_report",
          "label": "Overall table",
          "type": "File",
          "doc": "The global report summarizes the input complexes.",
          "outputBinding": {
            "glob": "stats_g.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read progress and input diagnostics here. The two reports are separate named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check for missing structures and filesystem errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The upstream reader additionally accepts shared fpocket options. Their interactions with Tpocket's short options are outside this form."
        ],
        "missingOutputs": [
          "With -k, Tpocket writes the native fpocket products beside the apo PDB. Inspect its shared writable directory."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "pairs"
              },
              {
                "input": "distance"
              },
              {
                "input": "keep"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "unsigned-distance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "distance"
              },
              "value": 0
            },
            "doc": "The distance parser expects an unsigned value.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "distance"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Evaluate paired apo/holo structures",
            "doc": "Prepare pairs.tsv and mount both structures named on each row. Inspect the LIG, COMPLEXE and APO columns of the detail table and open the separate global summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pairs"
              },
              {
                "input": "distance"
              },
              {
                "input": "keep"
              }
            ],
            "common": [
              {
                "input": "pairs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare pairs.tsv and mount both structures named on each row. Inspect the LIG, COMPLEXE and APO columns of the detail table and open the separate global summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.tsv"
                    }
                  }
                ]
              },
              {
                "key": "keep-native",
                "doc": "Keep the apo structure's native files and read both comparison tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "keep"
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
              "detail",
              "overall",
              "extra"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and input diagnostics here. The two reports are separate named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check for missing structures and filesystem errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "detail",
            "label": "Per-pair statistics",
            "doc": "The per-pair report begins with LIG, COMPLEXE and APO.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "overall",
            "label": "Overall statistics",
            "doc": "The global report summarizes the input complexes.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "extra",
            "label": "Retained fpocket files",
            "doc": "When requested, inspect the <apo-stem>_out directory beside the referenced apo PDB.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "keep"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#paired-names",
      "class": "CommandLineTool",
      "label": "Name the two comparison tables",
      "doc": "Read paired structures and evaluate the detected sites against the ligand in the holo structure. Use the default form for stats_p.txt and stats_g.txt. To name either output use the named form and give the default basename for any output you want to keep unchanged.",
      "baseCommand": [
        "taf-fpocket",
        "tpocket"
      ],
      "inputs": [
        {
          "id": "pairs",
          "label": "Apo/holo structure pairs",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-L",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the apo and holo coordinates and the ligand name for each pair.\nValue: One tab-separated text File with three columns per row in the order apo PDB, holo PDB, three-letter ligand code.\nIf omitted: Required.\nConditions: Use paths visible to the native program. A relative entry is read from its working directory. The list reader splits on whitespace. Use structure paths without embedded whitespace. The runner stages the list itself. Provide its named structures through a shared mount or prepare their paths separately. The ligand must occur in the holo PDB.\nExample: pairs.tsv containing an apo PDB path, a holo kinase PDB path and ATP.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "detail",
          "label": "Per-pair table name",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the destination of the per-pair comparison table.\nValue: A distinct job-local basename for exact CWL collection.\nIf omitted: This named-output form requires the path. The native default is stats_p.txt.\nConditions: Use a different name from the other table and the two stream captures.\nExample: detail.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "overall",
          "label": "Summary table name",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the destination of the pooled statistics table.\nValue: A distinct job-local basename for exact CWL collection.\nIf omitted: This named-output form requires the path. The native default is stats_g.txt.\nConditions: Use a different name from the other table and the two stream captures.\nExample: overall.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "distance",
          "label": "Interface distance",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the distance criterion used for evaluation of the structural pairs.\nValue: An unsigned distance in angstroms.\nIf omitted: The native criterion is 4.0 angstroms.\nConditions: Supply an ordinary unsigned decimal. The distance follows the selected method flag in the Dpocket form.\nExample: 4.5",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "keep",
          "label": "Keep native pocket files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-k"
          },
          "doc": "Purpose: Retain the underlying fpocket products for inspection.\nValue: A switch taking no value.\nIf omitted: Keep the two evaluation tables without requesting extra native files.\nConditions: Use a writable parent for each referenced structure. Here -k is the Tpocket output switch.\nExample: Enable -k to retain the native pocket files.",
          "taffish:cli": {
            "origin": "local",
            "short": "-k"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and input diagnostics here. The two reports are separate named files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Check for missing structures and filesystem errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "detail_report",
          "label": "Per-pair table",
          "type": "File",
          "doc": "The per-pair report begins with LIG, COMPLEXE and APO.",
          "outputBinding": {
            "glob": "$(inputs.detail)"
          }
        },
        {
          "id": "overall_report",
          "label": "Overall table",
          "type": "File",
          "doc": "The global report summarizes the input complexes.",
          "outputBinding": {
            "glob": "$(inputs.overall)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read progress and input diagnostics here. The two reports are separate named files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check for missing structures and filesystem errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The upstream reader additionally accepts shared fpocket options. Their interactions with Tpocket's short options are outside this form."
        ],
        "missingOutputs": [
          "With -k, Tpocket writes the native fpocket products beside the apo PDB. Inspect its shared writable directory."
        ],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "pairs"
              },
              {
                "input": "detail"
              },
              {
                "input": "overall"
              },
              {
                "input": "distance"
              },
              {
                "input": "keep"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "reserve-streams-detail",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "detail"
                  },
                  "value": "capture.stdout"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "detail"
                  },
                  "value": "capture.stderr"
                }
              ]
            },
            "doc": "Choose a result filename different from either captured stream so both results survive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "reserve-streams-overall",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "overall"
                  },
                  "value": "capture.stdout"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "overall"
                  },
                  "value": "capture.stderr"
                }
              ]
            },
            "doc": "Choose a result filename different from either captured stream so both results survive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "separate-tables",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "detail"
                },
                {
                  "input": "overall"
                }
              ]
            },
            "doc": "Use different filenames to retain the per-pair and summary tables separately.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "unsigned-distance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "distance"
              },
              "value": 0
            },
            "doc": "The distance parser expects an unsigned value.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "distance"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Evaluate paired apo/holo structures",
            "doc": "Prepare pairs.tsv and mount both structures named on each row. Inspect the LIG, COMPLEXE and APO columns of the detail table and open the separate global summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pairs"
              },
              {
                "input": "detail"
              },
              {
                "input": "overall"
              },
              {
                "input": "distance"
              },
              {
                "input": "keep"
              }
            ],
            "common": [
              {
                "input": "pairs"
              },
              {
                "input": "detail"
              },
              {
                "input": "overall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare pairs.tsv and mount both structures named on each row. Inspect the LIG, COMPLEXE and APO columns of the detail table and open the separate global summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "detail"
                    },
                    "value": "detail.txt"
                  },
                  {
                    "ref": {
                      "input": "overall"
                    },
                    "value": "overall.txt"
                  }
                ]
              },
              {
                "key": "keep-native",
                "doc": "Keep the apo structure's native files and read both comparison tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "detail"
                    },
                    "value": "detail.txt"
                  },
                  {
                    "ref": {
                      "input": "overall"
                    },
                    "value": "overall.txt"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "keep"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compare",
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
                            "input": "detail"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "detail"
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
                            "input": "overall"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "overall"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "detail",
              "overall",
              "extra"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and input diagnostics here. The two reports are separate named files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check for missing structures and filesystem errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "detail",
            "label": "Per-pair statistics",
            "doc": "The per-pair report begins with LIG, COMPLEXE and APO.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "overall",
            "label": "Overall statistics",
            "doc": "The global report summarizes the input complexes.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ]
          },
          {
            "key": "extra",
            "label": "Retained fpocket files",
            "doc": "When requested, inspect the <apo-stem>_out directory beside the referenced apo PDB.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tparams.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/headers/tparams.h",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/src/tpocket.c",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/tpocket-output/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-recheck-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "keep"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#snapshot-list",
      "class": "CommandLineTool",
      "label": "List the PDB files in a directory",
      "doc": "Use the fpocket script through python3. It has no shebang. It scans names ending in lowercase .pdb directly in the chosen directory, sorts numeric parts naturally and writes absolute paths. To reuse the list later those paths must remain mounted under the same names.",
      "baseCommand": [
        "taf-fpocket",
        "python3",
        "/opt/fpocket/share/scripts/createMDPocketInputFile.py"
      ],
      "inputs": [
        {
          "id": "directory",
          "label": "PDB snapshot directory",
          "type": "Directory",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Find frame filenames in the given directory.\nValue: One Directory resource staged by the runner.\nIf omitted: Required.\nConditions: Only immediate matching names are selected. For a later MDpocket invocation use a persistent path. A staged Directory can disappear when the job ends.\nExample: frames"
        },
        {
          "id": "output_name",
          "label": "Snapshot list filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one absolute frame path per line.\nValue: One relative job-local basename for automatic collection.\nIf omitted: Required.\nConditions: A pre-existing file at the destination is truncated. Avoid the stream capture filenames. An empty matching directory yields an empty list.\nExample: ordered.txt"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The script normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The script reports missing arguments, an absent directory and write errors here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "frame_list",
          "label": "Ordered PDB paths",
          "type": "File",
          "doc": "A text file in numeric filename order.",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The script normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The script reports missing arguments, an absent directory and write errors here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "directory"
              },
              {
                "input": "output_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "reserve-streams-output_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_name"
                  },
                  "value": "capture.stdout"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_name"
                  },
                  "value": "capture.stderr"
                }
              ]
            },
            "doc": "Choose a result filename different from either captured stream so both results survive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "write",
            "label": "Prepare an ordered snapshot list",
            "doc": "Provide a directory containing frame10.pdb and frame2.pdb and a fresh output name. The result lists frame2.pdb first. Any later job must have access to the paths printed in this list.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "output_name"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "output_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory containing frame10.pdb and frame2.pdb and a fresh output name. The result lists frame2.pdb first. Any later job must have access to the paths printed in this list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "frames"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "ordered.txt"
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
                      "op": "defined",
                      "ref": {
                        "input": "directory"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "ordered"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The script normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The script reports missing arguments, an absent directory and write errors here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          },
          {
            "key": "ordered",
            "label": "Ordered frame list",
            "doc": "Open the list to check absolute paths and frame order before passing it to MDpocket.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
      "id": "#snapshot-shared",
      "class": "CommandLineTool",
      "label": "List snapshots at a persistent shared path",
      "doc": "Use the fpocket script through python3. It has no shebang. It scans names ending in lowercase .pdb directly in the chosen directory, sorts numeric parts naturally and writes absolute paths. To reuse the list later those paths must remain mounted under the same names.",
      "baseCommand": [
        "taf-fpocket",
        "python3",
        "/opt/fpocket/share/scripts/createMDPocketInputFile.py"
      ],
      "inputs": [
        {
          "id": "directory_path",
          "label": "Persistent snapshot directory",
          "type": "string",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Find frame filenames in the given directory.\nValue: A native directory path already mounted at a stable location.\nIf omitted: Required.\nConditions: Only immediate matching names are selected. For a later MDpocket invocation use a persistent path. A staged Directory can disappear when the job ends.\nExample: work/frames"
        },
        {
          "id": "output_name",
          "label": "Snapshot list filename",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one absolute frame path per line.\nValue: One relative job-local basename for automatic collection.\nIf omitted: Required.\nConditions: A pre-existing file at the destination is truncated. Avoid the stream capture filenames. An empty matching directory yields an empty list.\nExample: ordered.txt"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The script normally leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The script reports missing arguments, an absent directory and write errors here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "frame_list",
          "label": "Ordered PDB paths",
          "type": "File",
          "doc": "A text file in numeric filename order.",
          "outputBinding": {
            "glob": "$(inputs.output_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This task uses named resources or takes no data."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The script normally leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The script reports missing arguments, an absent directory and write errors here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Fixed launcher, upstream argument readers and actual files from the indexed AMD64 image."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-03",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf"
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
                "input": "directory_path"
              },
              {
                "input": "output_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "reserve-streams-output_name",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_name"
                  },
                  "value": "capture.stdout"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "output_name"
                  },
                  "value": "capture.stderr"
                }
              ]
            },
            "doc": "Choose a result filename different from either captured stream so both results survive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "write",
            "label": "Prepare an ordered snapshot list",
            "doc": "Provide a directory containing frame10.pdb and frame2.pdb and a fresh output name. The result lists frame2.pdb first. Any later job must have access to the paths printed in this list.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory_path"
              },
              {
                "input": "output_name"
              }
            ],
            "common": [
              {
                "input": "directory_path"
              },
              {
                "input": "output_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a directory containing frame10.pdb and frame2.pdb and a fresh output name. The result lists frame2.pdb first. Any later job must have access to the paths printed in this list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory_path"
                    },
                    "value": "work/frames"
                  },
                  {
                    "ref": {
                      "input": "output_name"
                    },
                    "value": "ordered.txt"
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
                            "input": "directory_path"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "directory_path"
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
                            "input": "output_name"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "output_name"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
                  "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "ordered"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The script normally leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The script reports missing arguments, an absent directory and write errors here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          },
          {
            "key": "ordered",
            "label": "Ordered frame list",
            "doc": "Open the list to check absolute paths and frame order before passing it to MDpocket.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/wrapper-02/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/source/upstream/scripts/createMDPocketInputFile.py",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/list-helper/result.json",
              "../../../../../../logs/bio/tools/fpocket/4.2.3-r1/rev-1/products-01/md-list/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form describes the listed tasks. Check file contents, mounted paths and any documented side effects in the job environment."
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
