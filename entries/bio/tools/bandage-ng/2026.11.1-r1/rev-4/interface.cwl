{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 4,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged bandage-ng 2026.11.1-r1 release supplies BandageNG and its native subcommands, together with the release-specific bandage-ng launcher, GUI and smoke helpers. This descriptor contains 13 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bandage-ng",
    "name": "bandage-ng",
    "version": "2026.11.1-r1",
    "command": "taf-bandage-ng"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a native graph task",
      "doc": "The public native executable is BandageNG. Use info for graph metrics; reduce for a selected GFA; image for PNG/JPG/SVG; layout for coordinates; querypaths for local BLAST, minimap2 or HMMER query paths; load for an existing Qt desktop. Without a subcommand it opens the desktop GUI. Use bandage-ng-gui for the separate supervised browser session. The outer taf-bandage-ng package launcher is not a subcommand alias: keep BandageNG before info/image/etc in command mode. The raw root help/version does not create a GUI. Global rendering/search options are modeled only in selected subcommand forms.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "List native tasks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Display the root help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read all native options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Display all global and subcommand help.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "version",
          "label": "Read native version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print 2026.11.1, independently of the package revision.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "doc": "Help/version text for queries; a desktop session is interactive and has no promised stdout dataset.",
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
          "doc": "Help/version text for queries; a desktop session is interactive and has no promised stdout dataset."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native diagnostics; Qt requires a suitable desktop for interactive use."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Global scope, sizing, drawing, coloring and search parameters are modeled selectively on the relevant subcommands; remaining exact flags are listed in the option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --color, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --draw, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --gfapaths, --height, --hitsfasta, --ifilter, --iter, --jumps-as-links, --labelhits, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --path, --pathfasta, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --searcher, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --tsv, --unicolneg, --unicolpos, --unicolspe, --walk, --width. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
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
            "label": "List native tasks",
            "doc": "Display the root help. No data input or analysis output is involved.",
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
                "doc": "Display the root help. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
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
                "doc": "For this usage, select --help alone; omit --helpall and --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read all native options",
            "doc": "Display all global and subcommand help. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display all global and subcommand help. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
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
                "doc": "For this usage, select --helpall alone; omit --help and --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Print 2026.11.1, independently of the package revision. No data input or analysis output is involved.",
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
                "doc": "Print 2026.11.1, independently of the package revision. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --version alone; omit --help and --helpall. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "desktop",
            "label": "Open an empty desktop",
            "doc": "No data input or flags are required. An existing usable X desktop and DISPLAY are external prerequisites. Open a graph through the GUI or choose the load entry to name it. This is an interactive foreground process; no browser or port mapping is created.",
            "kind": "analysis",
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
                "doc": "No data input or flags are required. An existing usable X desktop and DISPLAY are external prerequisites. Open a graph through the GUI or choose the load entry to name it. This is an interactive foreground process; no browser or port mapping is created.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-desktop",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help/version text for queries; a desktop session is interactive and has no promised stdout dataset.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native diagnostics; Qt requires a suitable desktop for interactive use.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "desktop",
            "label": "Desktop GUI",
            "doc": "Bare BandageNG opens Qt in an existing X desktop. The caller supplies DISPLAY and working data paths. No GUI or display forwarding was validated here.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
        }
      }
    },
    {
      "id": "#launcher",
      "class": "CommandLineTool",
      "label": "Use the guarded direct launcher",
      "doc": "This helper has its own help and version banner, then execs BandageNG. No arguments or the load subcommand require DISPLAY and return 2 when it is absent. Other CLI subcommands forward to BandageNG. Use the separate typed native subcommand entries to construct those calls. bandage-ng load --help is still rejected without DISPLAY; BandageNG load --help is the non-GUI query path.",
      "baseCommand": [
        "taf-bandage-ng",
        "bandage-ng"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read direct-launcher help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Display helper usage.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read helper version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print BandageNG 2026.11.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "helpall",
          "label": "Read forwarded native options",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Forward --helpall to BandageNG.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Helper help/version or forwarded native output. Version is prefixed BandageNG.",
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
          "doc": "Helper help/version or forwarded native output. Version is prefixed BandageNG."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing DISPLAY diagnostic returns 2 for direct GUI paths."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native global options and subcommand operands are described on the corresponding BandageNG entries; this helper form models its own queries and bare desktop launch.",
          "Not modeled as typed fields in this entry: --nodes, --scope. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read direct-launcher help",
            "doc": "Display helper usage. No data input or analysis output is involved.",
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
                "doc": "Display helper usage. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "version"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --help alone; omit --version and --helpall. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "version",
            "label": "Read helper version",
            "doc": "Print BandageNG 2026.11.1. No data input or analysis output is involved.",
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
                "doc": "Print BandageNG 2026.11.1. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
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
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    }
                  ]
                },
                "doc": "For this usage, select --version alone; omit --help and --helpall. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read forwarded native options",
            "doc": "Forward --helpall to BandageNG. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Forward --helpall to BandageNG. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              },
              {
                "key": "single-query-report",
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
                "doc": "For this usage, select --helpall alone; omit --help and --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "desktop",
            "label": "Open a guarded desktop",
            "doc": "No data input or flags. Supply a working DISPLAY externally; otherwise the helper exits 2 before launching Qt. No actual desktop run was tested.",
            "kind": "analysis",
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
                "doc": "No data input or flags. Supply a working DISPLAY externally; otherwise the helper exits 2 before launching Qt. No actual desktop run was tested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "rules": [
              {
                "key": "select-desktop",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "version"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Helper help/version or forwarded native output. Version is prefixed BandageNG.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing DISPLAY diagnostic returns 2 for direct GUI paths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "desktop",
            "label": "Guarded desktop",
            "doc": "With a configured DISPLAY, open the native desktop in the foreground. This does not start the noVNC supervisor.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
        }
      }
    },
    {
      "id": "#load",
      "class": "CommandLineTool",
      "label": "Load a graph",
      "doc": "Open one graph in an existing Qt desktop. --draw also lays it out immediately. Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. No GUI session was run by this catalog work.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "load"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read load help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded load help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "draw",
          "label": "Draw after opening",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--draw"
          },
          "doc": "Purpose: Lay out the loaded graph automatically.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: The graph is loaded without an automatic draw request.\nConditions: No additional known condition.\nExample: Enable --draw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--draw"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress or status text; named results are documented below. For help, usage text only.",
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
          "doc": "Progress or status text; named results are documented below. For help, usage text only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --labelhits, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --path, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --searcher, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version, --walk. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "draw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read load help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded load help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "open",
            "label": "Load a graph into the desktop",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and an external usable DISPLAY. Optional draw=true requests immediate layout; otherwise use the GUI controls. GUI execution is untested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "draw"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and an external usable DISPLAY. Optional draw=true requests immediate layout; otherwise use the GUI controls. GUI execution is untested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  }
                ]
              },
              {
                "key": "draw",
                "doc": "Load and draw in the prepared X desktop.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "draw"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-open",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress or status text; named results are documented below. For help, usage text only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "desktop",
            "label": "Graph desktop",
            "doc": "An interactive Qt window; caller supplies a usable DISPLAY. Saving through the GUI is a separate user action, not a named CLI output.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#info",
      "class": "CommandLineTool",
      "label": "Info a graph",
      "doc": "Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "info"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read info help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded info help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "tsv",
          "label": "Write a tabular metric row",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--tsv"
          },
          "doc": "Purpose: Use the twenty-column headerless TSV representation.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native output is the labeled human report.\nConditions: No additional known condition.\nExample: Enable --tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tsv"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Read the extended option listing on stdout. No graph statistics are produced. Outside these queries: Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Read the extended option listing on stdout. No graph statistics are produced. Outside these queries: Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --labelhits, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --path, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --searcher, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version, --walk. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "tsv"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read info help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded info help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "query-helpall"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "human",
            "label": "Read graph metrics",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and leave tsv off. Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and leave tsv off. Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-human",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "tsv"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "tsv",
            "label": "Read one machine-oriented metric row",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and enable tsv. Preserve the field order stated in this entry; no header is written.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "tsv"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "tsv"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and enable tsv. Preserve the field order stated in this entry; no header is written.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tsv"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tsv",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "tsv"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and depths 42,3.5,7,2: median depth 7 and estimate 64, not total length 28. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/info-help/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/info-help/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-helpall",
            "label": "Extended command help",
            "doc": "Read the extended option listing on stdout. No graph statistics are produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/info-helpall/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/info-helpall/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#image",
      "class": "CommandLineTool",
      "label": "Image a graph",
      "doc": "Render the graph to a lowercase .png, .jpg or .svg filename. Existing files can be replaced. Raster output checks image saving, but SVG can exit 0 with QPainter errors and no file when the parent is missing. Verify a nonempty parseable file. Image layout is a visualization, not genomic coordinates or scientific validation.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "image"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read image help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded image help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "out",
          "label": "Output image file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 810,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination of the image result.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Required for data processing.\nConditions: Use an existing writable parent and a path distinct from inputs. Existing outputs may be replaced. Render the graph to a lowercase .png, .jpg or .svg filename. Existing files can be replaced. Raster output checks image saving, but SVG can exit 0 with QPainter errors and no file when the parent is missing. Verify a nonempty parseable file. Image layout is a visualization, not genomic coordinates or scientific validation.\nExample: graph.png"
        },
        {
          "id": "scope",
          "label": "Graph region",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "entire",
                "aroundnodes",
                "aroundhits",
                "aroundblast",
                "depthrange",
                "aroundcomponent"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select the graph region to process.\nValue: entire selects all nodes; aroundnodes selects a node neighborhood; aroundhits selects a hit neighborhood with the chosen searcher; aroundblast is the BLAST-only legacy alias; depthrange selects an inclusive depth interval; aroundcomponent selects complete connected components from named seeds.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundhits/aroundblast require query; depthrange requires both explicit limits; aroundcomponent requires nodes, path or walk. Native numeric aliases are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
          }
        },
        {
          "id": "searcher",
          "label": "Graph search backend",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blast",
                "minimap2",
                "hmmer"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--searcher"
          },
          "doc": "Purpose: Choose the local search engine used to find sequence hits in the graph.\nValue: blast uses nucleotide or protein FASTA with local BLAST; minimap2 uses nucleotide FASTA; hmmer uses DNA or protein HMM profiles with nhmmer or hmmsearch. Names are case sensitive. Native numeric aliases 0, 1 and 2 are not offered here.\nIf omitted: Native backend is blast; this description inserts no default.\nConditions: Supply FASTA for blast/minimap2 and a valid HMMER profile file for hmmer. Legacy aroundblast, --blastp and --blasthits require blast; --searchp and --blastp are mutually exclusive and are outside this typed form.\nExample: blast",
          "taffish:cli": {
            "origin": "local",
            "long": "--searcher"
          }
        },
        {
          "id": "nodes",
          "label": "Seed nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose nodes by identifier for a neighborhood or complete component.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
          }
        },
        {
          "id": "path_names",
          "label": "Seed GFA paths",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named P paths.\nValue: One comma-separated string of P names, the second field of each GFA P record.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: locus",
          "taffish:cli": {
            "origin": "local",
            "long": "--path"
          }
        },
        {
          "id": "walk",
          "label": "Seed GFA walks",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--walk",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named W walks.\nValue: One comma-separated string of W SeqId values (fourth GFA W field), such as ref; not sample#haplotype#SeqId.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: ref",
          "taffish:cli": {
            "origin": "local",
            "long": "--walk"
          }
        },
        {
          "id": "partial",
          "label": "Match node name fragments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to nodes seeds; path/walk names are exact. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
          "taffish:cli": {
            "origin": "local",
            "long": "--partial"
          }
        },
        {
          "id": "distance",
          "label": "Neighborhood distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or search hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundhits/aroundblast, not a cap on a complete connected component.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--distance"
          }
        },
        {
          "id": "mindepth",
          "label": "Minimum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--mindepth"
          }
        },
        {
          "id": "maxdepth",
          "label": "Maximum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "Graph search query",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 130,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences before choosing the region. Supply nucleotide/protein FASTA for blast, nucleotide FASTA for minimap2, or a valid DNA/protein HMMER profile for hmmer. An arbitrary text file can load zero HMM queries and still exit 0; verify the query count and hits.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundhits/aroundblast; omission requests no automatic search.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
          "taffish:cli": {
            "origin": "local",
            "long": "--query"
          }
        },
        {
          "id": "iterations",
          "label": "Layout effort",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "--iter"
          },
          "doc": "Purpose: Choose the native graph-layout quality level.\nValue: Integer level 0 through 4, not a count of optimization iterations.\nIf omitted: Native level is 2.\nConditions: Layout coordinates and row order can vary between runs; they are not sequence coordinates.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--iter"
          }
        },
        {
          "id": "linear",
          "label": "Linear layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "prefix": "--linear"
          },
          "doc": "Purpose: Request the native linear arrangement.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native linear layout is disabled.\nConditions: No additional known condition.\nExample: Enable --linear.",
          "taffish:cli": {
            "origin": "local",
            "long": "--linear"
          }
        },
        {
          "id": "width",
          "label": "Image width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 160,
            "prefix": "--width"
          },
          "doc": "Purpose: Request this raster dimension and SVG viewport dimension.\nValue: Integer pixels from 1 through 32767.\nIf omitted: If both dimensions are absent, native height is 1000 and width follows aspect ratio; if only one is given, the other follows aspect ratio.\nConditions: Large dimensions use more resources; a valid number does not guarantee allocation or file output.\nExample: 320",
          "taffish:cli": {
            "origin": "local",
            "long": "--width"
          }
        },
        {
          "id": "height",
          "label": "Image height",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 170,
            "prefix": "--height"
          },
          "doc": "Purpose: Request this raster dimension and SVG viewport dimension.\nValue: Integer pixels from 1 through 32767.\nIf omitted: If both dimensions are absent, native height is 1000 and width follows aspect ratio; if only one is given, the other follows aspect ratio.\nConditions: Large dimensions use more resources; a valid number does not guarantee allocation or file output.\nExample: 240",
          "taffish:cli": {
            "origin": "local",
            "long": "--height"
          }
        },
        {
          "id": "color",
          "label": "Node color CSV",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 180,
            "prefix": "--color",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a two-column node-name,color CSV for image coloring.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: This resource is unused unless the selected task requests it.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: colors.csv",
          "taffish:cli": {
            "origin": "local",
            "long": "--color"
          }
        },
        {
          "id": "names",
          "label": "Label names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 190,
            "prefix": "--names"
          },
          "doc": "Purpose: Show node names.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This label category is not requested.\nConditions: No additional known condition.\nExample: Enable --names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--names"
          }
        },
        {
          "id": "lengths",
          "label": "Label lengths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 200,
            "prefix": "--lengths"
          },
          "doc": "Purpose: Show node lengths.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This label category is not requested.\nConditions: No additional known condition.\nExample: Enable --lengths.",
          "taffish:cli": {
            "origin": "local",
            "long": "--lengths"
          }
        },
        {
          "id": "depth",
          "label": "Label depth",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 210,
            "prefix": "--depth"
          },
          "doc": "Purpose: Show stored node depths.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This label category is not requested.\nConditions: No additional known condition.\nExample: Enable --depth.",
          "taffish:cli": {
            "origin": "local",
            "long": "--depth"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress or status text; named results are documented below. For help, usage text only.",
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
          "doc": "Progress or status text; named results are documented below. For help, usage text only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --jumps-as-links, --labelhits, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              },
              {
                "input": "partial"
              },
              {
                "input": "distance"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              },
              {
                "input": "query"
              },
              {
                "input": "iterations"
              },
              {
                "input": "linear"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "color"
              },
              {
                "input": "names"
              },
              {
                "input": "lengths"
              },
              {
                "input": "depth"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "distance-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Native requirement: distance range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "distance"
                  }
                }
              ]
            }
          },
          {
            "key": "mindepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: mindepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                }
              ]
            }
          },
          {
            "key": "maxdepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: maxdepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            }
          },
          {
            "key": "nodes-scope-needs-seeds",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "nodes"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "nodes"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: nodes scope needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundnodes"
                }
              ]
            }
          },
          {
            "key": "component-needs-seeds",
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
                        "input": "nodes"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "nodes"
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
                        "input": "path_names"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "path_names"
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
                        "input": "walk"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "walk"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Native requirement: component needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundcomponent"
                }
              ]
            }
          },
          {
            "key": "hit-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: hit scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundhits"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundblast"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "legacy-scope-needs-blast",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "searcher"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "searcher"
                  },
                  "value": "blast"
                }
              ]
            },
            "doc": "Native requirement: legacy scope needs blast.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundblast"
                }
              ]
            }
          },
          {
            "key": "depth-scope-needs-limits",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            },
            "doc": "Native requirement: depth scope needs limits.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "depthrange"
                }
              ]
            }
          },
          {
            "key": "iterations-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 4
                }
              ]
            },
            "doc": "Native requirement: iterations range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "iterations"
                  }
                }
              ]
            }
          },
          {
            "key": "width-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "width"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "width"
                  },
                  "value": 32767
                }
              ]
            },
            "doc": "Native requirement: width range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "width"
                  }
                }
              ]
            }
          },
          {
            "key": "height-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "height"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "height"
                  },
                  "value": 32767
                }
              ]
            },
            "doc": "Native requirement: height range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "height"
                  }
                }
              ]
            }
          },
          {
            "key": "output-required",
            "severity": "error",
            "assert": {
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
            "doc": "Native requirement: output required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read image help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded image help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "width"
              },
              {
                "input": "height"
              },
              {
                "input": "iterations"
              },
              {
                "input": "linear"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  }
                ]
              },
              {
                "key": "pixels",
                "doc": "Render a 320 by 240 JPEG.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.jpg"
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 320
                  },
                  {
                    "ref": {
                      "input": "height"
                    },
                    "value": 240
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "linear"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-entire",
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
                            "input": "graph"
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "scope"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "entire"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              },
              {
                "input": "partial"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "partial",
                "doc": "Match the node-name fragment 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "partial"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-neighbors",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundnodes"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "component",
            "label": "Process complete connected components",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  }
                ]
              },
              {
                "key": "path",
                "doc": "Use P name locus from the example GFA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "path_names"
                    },
                    "value": "locus"
                  }
                ]
              },
              {
                "key": "walk",
                "doc": "Use W SeqId ref, not a composite sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "walk"
                    },
                    "value": "ref"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-component",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundcomponent"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "depthrange"
                  },
                  {
                    "ref": {
                      "input": "mindepth"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "maxdepth"
                    },
                    "value": 7.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-depth",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "depthrange"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              },
              {
                "key": "legacy-alias",
                "doc": "Use the BLAST-only legacy graph scope.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundblast"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blast",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundhits"
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundblast"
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
                                      "input": "searcher"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "searcher"
                                  },
                                  "value": "blast"
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "minimap2",
            "label": "Process a minimap2-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap2",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "minimap2"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "hmmer",
            "label": "Process an HMM-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  }
                ]
              },
              {
                "key": "protein-profile",
                "doc": "Search a prepared protein HMM against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.png"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.hmm"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmmer",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "hmmer"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "svg",
            "label": "Render a vector graph",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a lowercase .svg output. Verify the SVG itself; exit 0 can accompany a missing file. Optional label/color settings use colors.csv with a header node,color and rows such as 1,red.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "names"
              },
              {
                "input": "lengths"
              },
              {
                "input": "depth"
              },
              {
                "input": "color"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a lowercase .svg output. Verify the SVG itself; exit 0 can accompany a missing file. Optional label/color settings use colors.csv with a header node,color and rows such as 1,red.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.svg"
                  }
                ]
              },
              {
                "key": "labels",
                "doc": "Render named and depth-labeled nodes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "labels.svg"
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lengths"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "color"
                    },
                    "value": {
                      "class": "File",
                      "location": "colors.csv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-svg",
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
                            "input": "graph"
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
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress or status text; named results are documented below. For help, usage text only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "artifact",
            "label": "Named image output",
            "doc": "Render the graph to a lowercase .png, .jpg or .svg filename. Existing files can be replaced. Raster output checks image saving, but SVG can exit 0 with QPainter errors and no file when the parent is missing. Verify a nonempty parseable file. Image layout is a visualization, not genomic coordinates or scientific validation.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#reduce",
      "class": "CommandLineTool",
      "label": "Reduce a graph",
      "doc": "Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "reduce"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read reduce help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded reduce help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "out",
          "label": "Output reduce file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 810,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination of the reduce result.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Required for data processing.\nConditions: Use an existing writable parent and a path distinct from inputs. Existing outputs may be replaced. Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.\nExample: subset.gfa"
        },
        {
          "id": "scope",
          "label": "Graph region",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "entire",
                "aroundnodes",
                "aroundhits",
                "aroundblast",
                "depthrange",
                "aroundcomponent"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select the graph region to process.\nValue: entire selects all nodes; aroundnodes selects a node neighborhood; aroundhits selects a hit neighborhood with the chosen searcher; aroundblast is the BLAST-only legacy alias; depthrange selects an inclusive depth interval; aroundcomponent selects complete connected components from named seeds.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundhits/aroundblast require query; depthrange requires both explicit limits; aroundcomponent requires nodes, path or walk. Native numeric aliases are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
          }
        },
        {
          "id": "searcher",
          "label": "Graph search backend",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blast",
                "minimap2",
                "hmmer"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--searcher"
          },
          "doc": "Purpose: Choose the local search engine used to find sequence hits in the graph.\nValue: blast uses nucleotide or protein FASTA with local BLAST; minimap2 uses nucleotide FASTA; hmmer uses DNA or protein HMM profiles with nhmmer or hmmsearch. Names are case sensitive. Native numeric aliases 0, 1 and 2 are not offered here.\nIf omitted: Native backend is blast; this description inserts no default.\nConditions: Supply FASTA for blast/minimap2 and a valid HMMER profile file for hmmer. Legacy aroundblast, --blastp and --blasthits require blast; --searchp and --blastp are mutually exclusive and are outside this typed form.\nExample: blast",
          "taffish:cli": {
            "origin": "local",
            "long": "--searcher"
          }
        },
        {
          "id": "nodes",
          "label": "Seed nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose nodes by identifier for a neighborhood or complete component.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
          }
        },
        {
          "id": "path_names",
          "label": "Seed GFA paths",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named P paths.\nValue: One comma-separated string of P names, the second field of each GFA P record.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: locus",
          "taffish:cli": {
            "origin": "local",
            "long": "--path"
          }
        },
        {
          "id": "walk",
          "label": "Seed GFA walks",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--walk",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named W walks.\nValue: One comma-separated string of W SeqId values (fourth GFA W field), such as ref; not sample#haplotype#SeqId.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: ref",
          "taffish:cli": {
            "origin": "local",
            "long": "--walk"
          }
        },
        {
          "id": "partial",
          "label": "Match node name fragments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to nodes seeds; path/walk names are exact. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
          "taffish:cli": {
            "origin": "local",
            "long": "--partial"
          }
        },
        {
          "id": "distance",
          "label": "Neighborhood distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or search hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundhits/aroundblast, not a cap on a complete connected component.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--distance"
          }
        },
        {
          "id": "mindepth",
          "label": "Minimum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--mindepth"
          }
        },
        {
          "id": "maxdepth",
          "label": "Maximum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "Graph search query",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 130,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences before choosing the region. Supply nucleotide/protein FASTA for blast, nucleotide FASTA for minimap2, or a valid DNA/protein HMMER profile for hmmer. An arbitrary text file can load zero HMM queries and still exit 0; verify the query count and hits.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundhits/aroundblast; omission requests no automatic search.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
          "taffish:cli": {
            "origin": "local",
            "long": "--query"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress or status text; named results are documented below. For help, usage text only.",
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
          "doc": "Progress or status text; named results are documented below. For help, usage text only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --labelhits, --lengths, --linear, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              },
              {
                "input": "partial"
              },
              {
                "input": "distance"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              },
              {
                "input": "query"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "distance-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Native requirement: distance range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "distance"
                  }
                }
              ]
            }
          },
          {
            "key": "mindepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: mindepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                }
              ]
            }
          },
          {
            "key": "maxdepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: maxdepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            }
          },
          {
            "key": "nodes-scope-needs-seeds",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "nodes"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "nodes"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: nodes scope needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundnodes"
                }
              ]
            }
          },
          {
            "key": "component-needs-seeds",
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
                        "input": "nodes"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "nodes"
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
                        "input": "path_names"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "path_names"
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
                        "input": "walk"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "walk"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Native requirement: component needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundcomponent"
                }
              ]
            }
          },
          {
            "key": "hit-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: hit scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundhits"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundblast"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "legacy-scope-needs-blast",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "searcher"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "searcher"
                  },
                  "value": "blast"
                }
              ]
            },
            "doc": "Native requirement: legacy scope needs blast.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundblast"
                }
              ]
            }
          },
          {
            "key": "depth-scope-needs-limits",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            },
            "doc": "Native requirement: depth scope needs limits.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "depthrange"
                }
              ]
            }
          },
          {
            "key": "output-required",
            "severity": "error",
            "assert": {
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
            "doc": "Native requirement: output required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read reduce help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded reduce help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-entire",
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
                            "input": "graph"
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "scope"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "entire"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              },
              {
                "input": "partial"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "partial",
                "doc": "Match the node-name fragment 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "partial"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-neighbors",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundnodes"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "component",
            "label": "Process complete connected components",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  }
                ]
              },
              {
                "key": "path",
                "doc": "Use P name locus from the example GFA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "path_names"
                    },
                    "value": "locus"
                  }
                ]
              },
              {
                "key": "walk",
                "doc": "Use W SeqId ref, not a composite sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "walk"
                    },
                    "value": "ref"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-component",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundcomponent"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "depthrange"
                  },
                  {
                    "ref": {
                      "input": "mindepth"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "maxdepth"
                    },
                    "value": 7.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-depth",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "depthrange"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              },
              {
                "key": "legacy-alias",
                "doc": "Use the BLAST-only legacy graph scope.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundblast"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blast",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundhits"
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundblast"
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
                                      "input": "searcher"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "searcher"
                                  },
                                  "value": "blast"
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "minimap2",
            "label": "Process a minimap2-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap2",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "minimap2"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "hmmer",
            "label": "Process an HMM-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  }
                ]
              },
              {
                "key": "protein-profile",
                "doc": "Search a prepared protein HMM against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "subset.gfa"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.hmm"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmmer",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "hmmer"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress or status text; named results are documented below. For help, usage text only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "artifact",
            "label": "Named reduce output",
            "doc": "Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#querypaths",
      "class": "CommandLineTool",
      "label": "Querypaths a graph",
      "doc": "Search a graph with local BLAST (nucleotide/protein FASTA), minimap2 (nucleotide FASTA), or HMMER (DNA/protein HMM profiles); write <prefix>.tsv and optionally separate FASTA files. The TSV has fourteen columns: Query, Path, Length, Query start/end, Query covered by path/hits, Mean hit identity, Total hit mismatches/gap opens, Relative length, Length discrepancy, E-value product and Sequence or Sequence ID. Coordinates are one-based inclusive query positions; coverage and relative length are fractions/ratios, not percentages. In this version Mean hit identity is N/A even for a confirmed perfect 480-base hit because of the native output formatter. N/A does not imply no hit or low identity. Minimap2 and HMMER mismatch/gap-open counts are also N/A; the minimap2 node-hit E-value product is 0 from a native placeholder, not a computed significance value. Existing GFA-path rows can instead have N/A E-values and may duplicate a node-derived sequence. Protein-HMM hit endpoints are mapped to the first base of each terminal codon: the tested complete 120-residue match yields 358 DNA bases instead of 360. Do not assume full coding-sequence extraction. Preserve original GFA, query FASTA/HMM and TSV/FASTA for interpretation. An arbitrary non-HMM text input can load zero queries, exit 0 and write a header-only table without a diagnostic; verify loaded query counts and HMM contents. With no accepted paths the table is header-only and requested FASTAs are empty. Existing selected outputs are rejected. A missing output parent can yield exit 0, a success-looking Results message and no files; check stderr and every expected artifact. The global --query flag is forbidden here because the query file is positional.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "querypaths"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read querypaths help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded querypaths help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "queries",
          "label": "Query FASTA or HMM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 810,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide nucleotide/protein FASTA for blast, nucleotide FASTA for minimap2, or a valid DNA/protein profile HMM for hmmer. Verify that queries actually load; a file suffix is insufficient.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta"
        },
        {
          "id": "out",
          "label": "Result prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 820,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the TSV and optional FASTA outputs.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Required for data searches.\nConditions: Parent must exist and selected outputs must not already exist. Verify files despite exit 0.\nExample: matches"
        },
        {
          "id": "searcher",
          "label": "Graph search backend",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blast",
                "minimap2",
                "hmmer"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--searcher"
          },
          "doc": "Purpose: Choose the local search engine used to find sequence hits in the graph.\nValue: blast uses nucleotide or protein FASTA with local BLAST; minimap2 uses nucleotide FASTA; hmmer uses DNA or protein HMM profiles with nhmmer or hmmsearch. Names are case sensitive. Native numeric aliases 0, 1 and 2 are not offered here.\nIf omitted: Native backend is blast; this description inserts no default.\nConditions: Supply FASTA for blast/minimap2 and a valid HMMER profile file for hmmer. Legacy aroundblast, --blastp and --blasthits require blast; --searchp and --blastp are mutually exclusive and are outside this typed form.\nExample: blast",
          "taffish:cli": {
            "origin": "local",
            "long": "--searcher"
          }
        },
        {
          "id": "pathfasta",
          "label": "Write path FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--pathfasta"
          },
          "doc": "Purpose: Put path sequences in <out>_paths.fasta and sequence IDs in the TSV.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Path sequences remain in the TSV.\nConditions: No additional known condition.\nExample: Enable --pathfasta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pathfasta"
          }
        },
        {
          "id": "hitsfasta",
          "label": "Write hit FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--hitsfasta"
          },
          "doc": "Purpose: Write hit sequences in accepted paths to <out>_hits.fasta.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This additional output/search mode is disabled.\nConditions: No additional known condition.\nExample: Enable --hitsfasta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hitsfasta"
          }
        },
        {
          "id": "gfapaths",
          "label": "Search existing GFA paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--gfapaths"
          },
          "doc": "Purpose: Search existing GFA path sequences in addition to nodes; results may include both.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This additional output/search mode is disabled.\nConditions: No additional known condition.\nExample: Enable --gfapaths.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gfapaths"
          }
        },
        {
          "id": "pathnodes",
          "label": "Maximum nodes per query path",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--pathnodes"
          },
          "doc": "Purpose: Limit the number of graph nodes in each candidate query path.\nValue: Integer 1 through 50.\nIf omitted: Native value is 6.\nConditions: This is a path-search bound, not a required input node count.\nExample: 6",
          "taffish:cli": {
            "origin": "local",
            "long": "--pathnodes"
          }
        },
        {
          "id": "minpatcov",
          "label": "Minimum query fraction covered",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--minpatcov"
          },
          "doc": "Purpose: Require each candidate path to cover at least this fraction of the query.\nValue: Fraction 0.15 through 1, not percent.\nIf omitted: Native value is 0.9.\nConditions: Other native hit/path filters still apply; this threshold alone does not guarantee a path.\nExample: 0.9",
          "taffish:cli": {
            "origin": "local",
            "long": "--minpatcov"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress or status text; named results are documented below. For help, usage text only.",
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
          "doc": "Progress or status text; named results are documented below. For help, usage text only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --labelhits, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --path, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version, --walk. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              },
              {
                "input": "hitsfasta"
              },
              {
                "input": "gfapaths"
              },
              {
                "input": "pathnodes"
              },
              {
                "input": "minpatcov"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "query-file-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "queries"
              }
            },
            "doc": "Native requirement: query file required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "pathnodes-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "pathnodes"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pathnodes"
                  },
                  "value": 50
                }
              ]
            },
            "doc": "Native requirement: pathnodes range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "pathnodes"
                  }
                }
              ]
            }
          },
          {
            "key": "minpatcov-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "minpatcov"
                  },
                  "value": 0.15
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "minpatcov"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Native requirement: minpatcov range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "minpatcov"
                  }
                }
              ]
            }
          },
          {
            "key": "output-required",
            "severity": "error",
            "assert": {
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
            "doc": "Native requirement: output required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read querypaths help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded querypaths help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "blast-inline",
            "label": "Search with blast and keep sequences in TSV",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; protein FASTA is also supported through translated search.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "gfapaths"
              },
              {
                "input": "pathnodes"
              },
              {
                "input": "minpatcov"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; protein FASTA is also supported through translated search.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  }
                ]
              },
              {
                "key": "include-gfa-paths",
                "doc": "Also search sequences of existing P paths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "gfapaths"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "path-limits",
                "doc": "Explicit native path bounds.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "pathnodes"
                    },
                    "value": 6
                  },
                  {
                    "ref": {
                      "input": "minpatcov"
                    },
                    "value": 0.9
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Search protein query/profile against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blast-inline",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "searcher"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "blast"
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "pathfasta"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "blast-fasta",
            "label": "Search with blast and export FASTA",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; protein FASTA is also supported through translated search.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              },
              {
                "input": "hitsfasta"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; protein FASTA is also supported through translated search.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "hit-sequences",
                "doc": "Retain both path and hit sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hitsfasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Search protein query/profile against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blast-fasta",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "searcher"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "blast"
                            }
                          ]
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "pathfasta"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "minimap2-inline",
            "label": "Search with minimap2 and keep sequences in TSV",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; only nucleotide sequence queries are supported here.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "gfapaths"
              },
              {
                "input": "pathnodes"
              },
              {
                "input": "minpatcov"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; only nucleotide sequence queries are supported here.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  }
                ]
              },
              {
                "key": "include-gfa-paths",
                "doc": "Also search sequences of existing P paths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "gfapaths"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "path-limits",
                "doc": "Explicit native path bounds.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "pathnodes"
                    },
                    "value": 6
                  },
                  {
                    "ref": {
                      "input": "minpatcov"
                    },
                    "value": 0.9
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap2-inline",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "searcher"
                          },
                          "value": "minimap2"
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "pathfasta"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "minimap2-fasta",
            "label": "Search with minimap2 and export FASTA",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; only nucleotide sequence queries are supported here.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              },
              {
                "input": "hitsfasta"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare nucleotide query.fasta matching graph sequences; only nucleotide sequence queries are supported here.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "hit-sequences",
                "doc": "Retain both path and hit sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hitsfasta"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap2-fasta",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "searcher"
                          },
                          "value": "minimap2"
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "pathfasta"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "hmmer-inline",
            "label": "Search with hmmer and keep sequences in TSV",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA HMM profile with a compatible HMMER tool (for example hmmbuild --dna nucleotide.hmm aligned.fasta), or a protein profile with hmmbuild --amino. Supply the HMM file, not the alignment; verify loaded query count.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. Protein HMM paths can omit the last two coding bases because of native endpoint mapping; verify nucleotide coordinates. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "gfapaths"
              },
              {
                "input": "pathnodes"
              },
              {
                "input": "minpatcov"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA HMM profile with a compatible HMMER tool (for example hmmbuild --dna nucleotide.hmm aligned.fasta), or a protein profile with hmmbuild --amino. Supply the HMM file, not the alignment; verify loaded query count.  Set graph, queries, out and searcher. Leave pathfasta off: matches.tsv contains path sequences; optional gfapaths also searches existing GFA paths. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. Protein HMM paths can omit the last two coding bases because of native endpoint mapping; verify nucleotide coordinates. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  }
                ]
              },
              {
                "key": "include-gfa-paths",
                "doc": "Also search sequences of existing P paths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "gfapaths"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "path-limits",
                "doc": "Explicit native path bounds.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "pathnodes"
                    },
                    "value": 6
                  },
                  {
                    "ref": {
                      "input": "minpatcov"
                    },
                    "value": 0.9
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Search protein query/profile against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmmer-inline",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "searcher"
                          },
                          "value": "hmmer"
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "pathfasta"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "hmmer-fasta",
            "label": "Search with hmmer and export FASTA",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA HMM profile with a compatible HMMER tool (for example hmmbuild --dna nucleotide.hmm aligned.fasta), or a protein profile with hmmbuild --amino. Supply the HMM file, not the alignment; verify loaded query count.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. Protein HMM paths can omit the last two coding bases because of native endpoint mapping; verify nucleotide coordinates. This bounded graph-path search is not scientific validation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              },
              {
                "input": "hitsfasta"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "out"
              },
              {
                "input": "searcher"
              },
              {
                "input": "pathfasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA HMM profile with a compatible HMMER tool (for example hmmbuild --dna nucleotide.hmm aligned.fasta), or a protein profile with hmmbuild --amino. Supply the HMM file, not the alignment; verify loaded query count.  Set graph, queries, out and searcher. Enable pathfasta: matches.tsv references IDs in matches_paths.fasta; optional hitsfasta writes matches_hits.fasta. Inspect the query count and every expected artifact; header-only TSV and empty FASTAs indicate no accepted paths, but do not validate the query file. Protein HMM paths can omit the last two coding bases because of native endpoint mapping; verify nucleotide coordinates. This bounded graph-path search is not scientific validation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "hit-sequences",
                "doc": "Retain both path and hit sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hitsfasta"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Search protein query/profile against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "matches"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "pathfasta"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmmer-fasta",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "searcher"
                          },
                          "value": "hmmer"
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "pathfasta"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress or status text; named results are documented below. For help, usage text only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "matches",
            "label": "Query-path result files",
            "doc": "Search a graph with local BLAST (nucleotide/protein FASTA), minimap2 (nucleotide FASTA), or HMMER (DNA/protein HMM profiles); write <prefix>.tsv and optionally separate FASTA files. The TSV has fourteen columns: Query, Path, Length, Query start/end, Query covered by path/hits, Mean hit identity, Total hit mismatches/gap opens, Relative length, Length discrepancy, E-value product and Sequence or Sequence ID. Coordinates are one-based inclusive query positions; coverage and relative length are fractions/ratios, not percentages. In this version Mean hit identity is N/A even for a confirmed perfect 480-base hit because of the native output formatter. N/A does not imply no hit or low identity. Minimap2 and HMMER mismatch/gap-open counts are also N/A; the minimap2 node-hit E-value product is 0 from a native placeholder, not a computed significance value. Existing GFA-path rows can instead have N/A E-values and may duplicate a node-derived sequence. Protein-HMM hit endpoints are mapped to the first base of each terminal codon: the tested complete 120-residue match yields 358 DNA bases instead of 360. Do not assume full coding-sequence extraction. Preserve original GFA, query FASTA/HMM and TSV/FASTA for interpretation. An arbitrary non-HMM text input can load zero queries, exit 0 and write a header-only table without a diagnostic; verify loaded query counts and HMM contents. With no accepted paths the table is header-only and requested FASTAs are empty. Existing selected outputs are rejected. A missing output parent can yield exit 0, a success-looking Results message and no files; check stderr and every expected artifact. The global --query flag is forbidden here because the query file is positional.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#layout",
      "class": "CommandLineTool",
      "label": "Layout a graph",
      "doc": "Write graph layout coordinates, replacing an existing output. Lowercase .layout is a JSON object mapping oriented node IDs to arrays of [x,y] points; .tsv is headerless oriented-node, x, y with only the first point of each polyline. Row order and layout can vary. These are drawing coordinates, not sequence positions. Missing output parents yield an error on stdout and exit 1.",
      "baseCommand": [
        "taf-bandage-ng",
        "BandageNG",
        "layout"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read layout help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print native subcommand help without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "helpall",
          "label": "Read expanded layout help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--helpall"
          },
          "doc": "Purpose: Print the native helpall response without data.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --helpall.",
          "taffish:cli": {
            "origin": "local",
            "long": "--helpall"
          }
        },
        {
          "id": "graph",
          "label": "Assembly graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 800,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "out",
          "label": "Output layout file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 810,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the destination of the layout result.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Required for data processing.\nConditions: Use an existing writable parent and a path distinct from inputs. Existing outputs may be replaced. Write graph layout coordinates, replacing an existing output. Lowercase .layout is a JSON object mapping oriented node IDs to arrays of [x,y] points; .tsv is headerless oriented-node, x, y with only the first point of each polyline. Row order and layout can vary. These are drawing coordinates, not sequence positions. Missing output parents yield an error on stdout and exit 1.\nExample: graph.tsv"
        },
        {
          "id": "scope",
          "label": "Graph region",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "entire",
                "aroundnodes",
                "aroundhits",
                "aroundblast",
                "depthrange",
                "aroundcomponent"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select the graph region to process.\nValue: entire selects all nodes; aroundnodes selects a node neighborhood; aroundhits selects a hit neighborhood with the chosen searcher; aroundblast is the BLAST-only legacy alias; depthrange selects an inclusive depth interval; aroundcomponent selects complete connected components from named seeds.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundhits/aroundblast require query; depthrange requires both explicit limits; aroundcomponent requires nodes, path or walk. Native numeric aliases are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
          }
        },
        {
          "id": "searcher",
          "label": "Graph search backend",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blast",
                "minimap2",
                "hmmer"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--searcher"
          },
          "doc": "Purpose: Choose the local search engine used to find sequence hits in the graph.\nValue: blast uses nucleotide or protein FASTA with local BLAST; minimap2 uses nucleotide FASTA; hmmer uses DNA or protein HMM profiles with nhmmer or hmmsearch. Names are case sensitive. Native numeric aliases 0, 1 and 2 are not offered here.\nIf omitted: Native backend is blast; this description inserts no default.\nConditions: Supply FASTA for blast/minimap2 and a valid HMMER profile file for hmmer. Legacy aroundblast, --blastp and --blasthits require blast; --searchp and --blastp are mutually exclusive and are outside this typed form.\nExample: blast",
          "taffish:cli": {
            "origin": "local",
            "long": "--searcher"
          }
        },
        {
          "id": "nodes",
          "label": "Seed nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose nodes by identifier for a neighborhood or complete component.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
          }
        },
        {
          "id": "path_names",
          "label": "Seed GFA paths",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--path",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named P paths.\nValue: One comma-separated string of P names, the second field of each GFA P record.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: locus",
          "taffish:cli": {
            "origin": "local",
            "long": "--path"
          }
        },
        {
          "id": "walk",
          "label": "Seed GFA walks",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--walk",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose complete components containing named W walks.\nValue: One comma-separated string of W SeqId values (fourth GFA W field), such as ref; not sample#haplotype#SeqId.\nIf omitted: Native value is an empty string, despite help displaying [0].\nConditions: Used by the selected scope. Empty or whitespace-only seed sets do not select nodes. Names must exist in the graph; walk export is not lossless.\nExample: ref",
          "taffish:cli": {
            "origin": "local",
            "long": "--walk"
          }
        },
        {
          "id": "partial",
          "label": "Match node name fragments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to nodes seeds; path/walk names are exact. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
          "taffish:cli": {
            "origin": "local",
            "long": "--partial"
          }
        },
        {
          "id": "distance",
          "label": "Neighborhood distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or search hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundhits/aroundblast, not a cap on a complete connected component.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--distance"
          }
        },
        {
          "id": "mindepth",
          "label": "Minimum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--mindepth"
          }
        },
        {
          "id": "maxdepth",
          "label": "Maximum node depth",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose stored depth lies within the inclusive interval.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "Graph search query",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 130,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences before choosing the region. Supply nucleotide/protein FASTA for blast, nucleotide FASTA for minimap2, or a valid DNA/protein HMMER profile for hmmer. An arbitrary text file can load zero HMM queries and still exit 0; verify the query count and hits.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundhits/aroundblast; omission requests no automatic search.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
          "taffish:cli": {
            "origin": "local",
            "long": "--query"
          }
        },
        {
          "id": "iterations",
          "label": "Layout effort",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "--iter"
          },
          "doc": "Purpose: Choose the native graph-layout quality level.\nValue: Integer level 0 through 4, not a count of optimization iterations.\nIf omitted: Native level is 2.\nConditions: Layout coordinates and row order can vary between runs; they are not sequence coordinates.\nExample: 0",
          "taffish:cli": {
            "origin": "local",
            "long": "--iter"
          }
        },
        {
          "id": "linear",
          "label": "Linear layout",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 150,
            "prefix": "--linear"
          },
          "doc": "Purpose: Request the native linear arrangement.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native linear layout is disabled.\nConditions: No additional known condition.\nExample: Enable --linear.",
          "taffish:cli": {
            "origin": "local",
            "long": "--linear"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Progress or status text; named results are documented below. For help, usage text only.",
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
          "doc": "Progress or status text; named results are documented below. For help, usage text only."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Additional native global rendering/search controls are outside the selected typed tasks; consult the exact option inventory.",
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --jumps-as-links, --labelhits, --lengths, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --searchp, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "helpall"
              },
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              },
              {
                "input": "partial"
              },
              {
                "input": "distance"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              },
              {
                "input": "query"
              },
              {
                "input": "iterations"
              },
              {
                "input": "linear"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "graph-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "graph"
              }
            },
            "doc": "Native requirement: graph required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "distance-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "distance"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Native requirement: distance range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "distance"
                  }
                }
              ]
            }
          },
          {
            "key": "mindepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "mindepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: mindepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                }
              ]
            }
          },
          {
            "key": "maxdepth-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "maxdepth"
                  },
                  "value": 1000000
                }
              ]
            },
            "doc": "Native requirement: maxdepth range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            }
          },
          {
            "key": "nodes-scope-needs-seeds",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "nodes"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "nodes"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: nodes scope needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundnodes"
                }
              ]
            }
          },
          {
            "key": "component-needs-seeds",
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
                        "input": "nodes"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "nodes"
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
                        "input": "path_names"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "path_names"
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
                        "input": "walk"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "walk"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "doc": "Native requirement: component needs seeds.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundcomponent"
                }
              ]
            }
          },
          {
            "key": "hit-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: hit scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundhits"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "scope"
                      },
                      "value": "aroundblast"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "legacy-scope-needs-blast",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "searcher"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "searcher"
                  },
                  "value": "blast"
                }
              ]
            },
            "doc": "Native requirement: legacy scope needs blast.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "aroundblast"
                }
              ]
            }
          },
          {
            "key": "depth-scope-needs-limits",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mindepth"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maxdepth"
                  }
                }
              ]
            },
            "doc": "Native requirement: depth scope needs limits.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "scope"
                  },
                  "value": "depthrange"
                }
              ]
            }
          },
          {
            "key": "iterations-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 4
                }
              ]
            },
            "doc": "Native requirement: iterations range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "help"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "helpall"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "iterations"
                  }
                }
              ]
            }
          },
          {
            "key": "output-required",
            "severity": "error",
            "assert": {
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
            "doc": "Native requirement: output required.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "helpall"
                    }
                  }
                ]
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read layout help",
            "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                "doc": "Print native subcommand help without data. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "helpall",
            "label": "Read expanded layout help",
            "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "helpall"
              }
            ],
            "common": [
              {
                "input": "helpall"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the native helpall response without data. No data input or analysis output is involved.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "helpall"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-helpall",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "helpall"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-entire",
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
                            "input": "graph"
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
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "scope"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "entire"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              },
              {
                "input": "partial"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "distance"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "partial",
                "doc": "Match the node-name fragment 1.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundnodes"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "distance"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "partial"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-neighbors",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundnodes"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "component",
            "label": "Process complete connected components",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              },
              {
                "input": "path_names"
              },
              {
                "input": "walk"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "nodes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a node seed; the whole connected component is selected regardless of distance. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "nodes"
                    },
                    "value": "1"
                  }
                ]
              },
              {
                "key": "path",
                "doc": "Use P name locus from the example GFA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "path_names"
                    },
                    "value": "locus"
                  }
                ]
              },
              {
                "key": "walk",
                "doc": "Use W SeqId ref, not a composite sample name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundcomponent"
                  },
                  {
                    "ref": {
                      "input": "walk"
                    },
                    "value": "ref"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-component",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundcomponent"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "mindepth"
              },
              {
                "input": "maxdepth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "depthrange"
                  },
                  {
                    "ref": {
                      "input": "mindepth"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "maxdepth"
                    },
                    "value": 7.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-depth",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "depthrange"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              },
              {
                "key": "legacy-alias",
                "doc": "Use the BLAST-only legacy graph scope.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundblast"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "blast"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blast",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "any",
                              "args": [
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundhits"
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "scope"
                                  },
                                  "value": "aroundblast"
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
                                      "input": "searcher"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "searcher"
                                  },
                                  "value": "blast"
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "minimap2",
            "label": "Process a minimap2-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare matching nucleotide query FASTA and graph sequences. Minimap2 finds local nucleotide hits; check actual hit coordinates rather than assuming whole-query coverage. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "minimap2"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-minimap2",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "minimap2"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "hmmer",
            "label": "Process an HMM-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "scope"
              },
              {
                "input": "searcher"
              },
              {
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare a valid DNA or protein profile HMM with a compatible HMMER tool, then search the graph. Supply the profile, not its unconverted FASTA alignment. Verify the loaded query count and selected node IDs. Inspect artifact; verify selected node IDs against the original graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.hmm"
                    }
                  }
                ]
              },
              {
                "key": "protein-profile",
                "doc": "Search a prepared protein HMM against translated graph sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "search.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.tsv"
                  },
                  {
                    "ref": {
                      "input": "scope"
                    },
                    "value": "aroundhits"
                  },
                  {
                    "ref": {
                      "input": "searcher"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "query"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.hmm"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmmer",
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
                            "input": "graph"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out"
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "scope"
                              },
                              "value": "aroundhits"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "searcher"
                              },
                              "value": "hmmer"
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "query"
                              }
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "polylines",
            "label": "Save complete layout polylines",
            "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Choose a lowercase .layout output for JSON polylines; TSV stores only the first point. These coordinates are for drawing. Use an existing writable parent; output can be replaced.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              },
              {
                "input": "iterations"
              },
              {
                "input": "linear"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably GFA with explicit S sequences, L orientations/overlaps and DP/dp depth tags. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Choose a lowercase .layout output for JSON polylines; TSV stores only the first point. These coordinates are for drawing. Use an existing writable parent; output can be replaced.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "graph.layout"
                  }
                ]
              },
              {
                "key": "linear",
                "doc": "Explicit low-effort linear layout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "graph.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "linear.layout"
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "linear"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-polylines",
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
                            "input": "graph"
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
                      "op": "not",
                      "arg": {
                        "op": "any",
                        "args": [
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "help"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "helpall"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress or status text; named results are documented below. For help, usage text only.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "artifact",
            "label": "Named layout output",
            "doc": "Write graph layout coordinates, replacing an existing output. Lowercase .layout is a JSON object mapping oriented node IDs to arrays of [x,y] points; .tsv is headerless oriented-node, x, y with only the first point of each polyline. Row order and layout can vary. These are drawing coordinates, not sequence positions. Missing output parents yield an error on stdout and exit 1.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "id": "#gui",
      "class": "CommandLineTool",
      "label": "Start a supervised browser session",
      "doc": "Start a foreground supervised noVNC session with Xvfb, twm, x11vnc, websockify and BandageNG. The caller must arrange the backend filesystem, a writable working directory, Linux /proc visibility, free display/ports and an external browser. CWL and this form do not publish container ports, create SSH tunnels, detach a service or open a browser. Native default has no password. The bind address defaults to 127.0.0.1 when APPTAINER_CONTAINER or SINGULARITY_CONTAINER has a nonempty value, otherwise 0.0.0.0; examples explicitly choose 127.0.0.1. For a container, follow the tagged deployment instructions for host-loopback mapping and a compatible container bind address; host-port and url-host only change the printed URL. A log message saying starting is not readiness. A unique private session directory holds component logs, child PIDs and GUI state. Normal cleanup without explicit log-dir removes it; explicit log-dir or service failure preserves top-level diagnostics while cleaning private runtime subdirectories. Cleanup guards can retain objects. Status, caught service startup/supervision errors and component log tails normally go to stdout, with stderr fallback when stdout is unavailable; argparse option errors go to stderr. The supervisor intends to stop its children on SIGINT/TERM and returns 130/143; SIGHUP is handled as TERM. Other components are checked before accepting a normal application exit. Actual GUI, signal cleanup, browser interaction and three backends have not been validated by this catalog work. Only help and parameter rejection were run. No Logan/network download is an offline example.",
      "baseCommand": [
        "taf-bandage-ng",
        "bandage-ng-gui"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read browser-session help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read argparse usage without starting a service.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "port",
          "label": "HTTP port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--port"
          },
          "doc": "Purpose: Set the HTTP listener used by the noVNC bridge.\nValue: Integer port 1024 through 65535.\nIf omitted: Native value is 5801.\nConditions: HTTP and VNC ports must differ and be free. Host port is only printed.\nExample: 5811",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          }
        },
        {
          "id": "host_port",
          "label": "Printed host port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Change only the host port printed in the URL and tunnel hint; this does not publish or map a port.\nValue: Integer port 1024 through 65535.\nIf omitted: Native value is the HTTP port.\nConditions: HTTP and VNC ports must differ and be free. Host port is only printed.\nExample: 5811",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "vnc_port",
          "label": "Internal VNC port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--vnc-port"
          },
          "doc": "Purpose: Set the loopback x11vnc listener used by the bridge.\nValue: Integer port 1024 through 65535.\nIf omitted: Native value is 5901.\nConditions: HTTP and VNC ports must differ and be free. Host port is only printed.\nExample: 5911",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
          }
        },
        {
          "id": "window_top_offset",
          "label": "Workbench top offset",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--window-top-offset"
          },
          "doc": "Purpose: Reserve this many desktop pixels above the fitted workbench.\nValue: Integer pixels, zero or greater.\nIf omitted: Native value is 48.\nConditions: With window fitting enabled, desktop height minus this value minus 34 must be at least 480.\nExample: 48",
          "taffish:cli": {
            "origin": "local",
            "long": "--window-top-offset"
          }
        },
        {
          "id": "startup_timeout",
          "label": "Readiness deadline",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Bound the supervisor readiness wait.\nValue: Finite seconds from 1 through 300.\nIf omitted: Native deadline is 120 seconds.\nConditions: Passing argument validation does not establish that a GUI can start in this environment.\nExample: 120",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          }
        },
        {
          "id": "bind_address",
          "label": "HTTP listening address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Bind the HTTP bridge on all IPv4 interfaces or on backend loopback only.\nValue: One case-sensitive value: 0.0.0.0, 127.0.0.1.\nIf omitted: Native value is 127.0.0.1 when APPTAINER_CONTAINER or SINGULARITY_CONTAINER has a nonempty value, otherwise 0.0.0.0.\nConditions: Backend loopback is not automatically host loopback. Arrange any host-loopback mapping or tunnel outside this form.\nExample: 127.0.0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          }
        },
        {
          "id": "display",
          "label": "Virtual X display",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the Xvfb display number.\nValue: A colon followed by one through four decimal digits.\nIf omitted: Native value is :1.\nConditions: The corresponding X lock/socket must be unused; occupied endpoints are rejected, not removed.\nExample: :11",
          "taffish:cli": {
            "origin": "local",
            "long": "--display"
          }
        },
        {
          "id": "geometry",
          "label": "Virtual desktop size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the virtual desktop dimensions.\nValue: WIDTHxHEIGHT, width 640..3840 and height 480..2160.\nIf omitted: Native value is 1440x900.\nConditions: With fitting enabled, width-20 >= 640 and height-window_top_offset-34 >= 480. Default offset is 48; 640x480 therefore fails unless no_fit_window is enabled.\nExample: 1000x720",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometry"
          }
        },
        {
          "id": "url_host",
          "label": "Printed host name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change the host text in the printed URL only.\nValue: Letters, digits, dot, underscore or hyphen; no scheme, slash, port or IPv6 colon.\nIf omitted: Native value is 127.0.0.1.\nConditions: Does not change the bind address, create DNS or route a connection.\nExample: 127.0.0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
          }
        },
        {
          "id": "no_fit_window",
          "label": "Keep native window sizing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--no-fit-window"
          },
          "doc": "Purpose: Disable automatic resizing and positioning of the workbench.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: The supervisor fits the main workbench into the virtual desktop.\nConditions: The base desktop bounds still apply. GUI behavior has not been verified here.\nExample: Enable --no-fit-window.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-fit-window"
          }
        },
        {
          "id": "password",
          "label": "VNC password",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Enable password authentication for the VNC session.\nValue: A password string; examples use a fictional placeholder only.\nIf omitted: Native default has no password.\nConditions: Mutually exclusive with no_password. An explicitly empty string is rejected. Passwords passed on a command line may be observable to local process inspection.\nExample: synthetic-example-only",
          "taffish:cli": {
            "origin": "local",
            "long": "--password"
          }
        },
        {
          "id": "no_password",
          "label": "Explicit no-password mode",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--no-password"
          },
          "doc": "Purpose: Explicitly select the native unauthenticated VNC mode.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Without password, native behavior is also unauthenticated.\nConditions: Mutually exclusive with any supplied password, including an empty string.\nExample: Enable --no-password.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-password"
          }
        },
        {
          "id": "log_dir",
          "label": "Session log parent",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 130,
            "prefix": "--log-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place a unique private session directory under this persistent parent.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Native temporary-directory selection is used.\nConditions: The parent must not contain .. components or symlinks. Missing parents and the unique child use mode 0700; existing parent permissions remain. Log files use mode 0600. Explicit log-dir preserves top-level diagnostic files after cleanup; private runtime directories are removed when safe. Without log-dir, normal cleanup removes the temporary session; failures or cleanup guards may retain evidence.\nExample: session-logs",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-dir"
          }
        },
        {
          "id": "upstream",
          "label": "Native GUI argument tokens",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 900,
            "prefix": "--",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Forward ordered arguments after the helper options to BandageNG.\nValue: An ordered array of native argument strings, such as [\"load\",\"graph.gfa\",\"--draw\"].\nIf omitted: Open an empty native desktop.\nConditions: Each token is encoded separately. Files named inside this array must already be visible to the backend; string tokens do not stage a File. Keep helper options before this array. Do not put shell quoting or shell operators in values.\nExample: [\"load\",\"graph.gfa\",\"--draw\"]",
          "taffish:cli": {
            "origin": "local",
            "long": "--"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: Starting/readiness messages, printed URL/tunnel instructions and log directory. Caught startup/supervision errors and component log tails normally go to stdout with stderr fallback. These are service status, not graph data.",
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
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: Starting/readiness messages, printed URL/tunnel instructions and log directory. Caught startup/supervision errors and component log tails normally go to stdout with stderr fallback. These are service status, not graph data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Argparse option errors go to stderr and return 2. stdout failures fall back to stderr for service messages; inspect both streams. GUI lifecycle has not been run here."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Forwarded upstream arguments are an ordered token list; their complete native types and constraints are not modeled here. Geometry/display/hostname syntax and the fitted-size inequality require native validation; the finite draft predicates cannot express them."
        ],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "window_top_offset"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "url_host"
              },
              {
                "input": "no_fit_window"
              },
              {
                "input": "password"
              },
              {
                "input": "no_password"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "upstream"
              }
            ]
          }
        ],
        "rules": [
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
            "doc": "Native requirement: port range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "port"
                  }
                }
              ]
            }
          },
          {
            "key": "host_port-range",
            "severity": "error",
            "assert": {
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
            },
            "doc": "Native requirement: host_port range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
                  }
                }
              ]
            }
          },
          {
            "key": "vnc_port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Native requirement: vnc_port range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "vnc_port"
                  }
                }
              ]
            }
          },
          {
            "key": "window_top_offset-range",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "window_top_offset"
              },
              "value": 0
            },
            "doc": "Native requirement: window_top_offset range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "window_top_offset"
                  }
                }
              ]
            }
          },
          {
            "key": "startup_timeout-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "startup_timeout"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "startup_timeout"
                  },
                  "value": 300
                }
              ]
            },
            "doc": "Native requirement: startup_timeout range.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "startup_timeout"
                  }
                }
              ]
            }
          },
          {
            "key": "bind_address-choices",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind_address"
                  },
                  "value": "0.0.0.0"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind_address"
                  },
                  "value": "127.0.0.1"
                }
              ]
            },
            "doc": "Native requirement: bind_address choices.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "bind_address"
                  }
                }
              ]
            }
          },
          {
            "key": "auth-options-exclusive",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "password"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "no_password"
                    }
                  }
                ]
              }
            },
            "doc": "Native requirement: auth options exclusive.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "help"
                }
              }
            }
          },
          {
            "key": "password-nonempty",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "password"
              },
              "value": ""
            },
            "doc": "Native requirement: password nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "password"
                  }
                }
              ]
            }
          },
          {
            "key": "explicit-ports-distinct",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "port"
                },
                {
                  "input": "vnc_port"
                }
              ]
            },
            "doc": "Native requirement: explicit ports distinct.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "port"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "vnc_port"
                  }
                }
              ]
            }
          },
          {
            "key": "http-vs-default-vnc",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "port"
              },
              "value": 5901
            },
            "doc": "Native requirement: http vs default vnc.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "port"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "vnc_port"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "vnc-vs-default-http",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "vnc_port"
              },
              "value": 5801
            },
            "doc": "Native requirement: vnc vs default http.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ],
            "when": {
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
                  "op": "defined",
                  "ref": {
                    "input": "vnc_port"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "port"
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
            "label": "Read browser-session help",
            "doc": "Read argparse usage without starting a service. No data input or analysis output is involved.",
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
                "doc": "Read argparse usage without starting a service. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "empty",
            "label": "Start an empty browser desktop",
            "doc": "No graph input. Explicitly set bind_address=127.0.0.1; prepare a backend where its loopback is reachable through the caller-managed route. Leave upstream absent. The foreground session prints status and a URL; the caller must wait for readiness and later stop the session. GUI execution remains untested.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bind_address"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "window_top_offset"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "no_fit_window"
              },
              {
                "input": "no_password"
              },
              {
                "input": "password"
              },
              {
                "input": "url_host"
              }
            ],
            "common": [
              {
                "input": "bind_address"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No graph input. Explicitly set bind_address=127.0.0.1; prepare a backend where its loopback is reachable through the caller-managed route. Leave upstream absent. The foreground session prints status and a URL; the caller must wait for readiness and later stop the session. GUI execution remains untested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  }
                ]
              },
              {
                "key": "sizing",
                "doc": "Configure an isolated virtual display and valid fitted desktop.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 5811
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 5811
                  },
                  {
                    "ref": {
                      "input": "vnc_port"
                    },
                    "value": 5911
                  },
                  {
                    "ref": {
                      "input": "display"
                    },
                    "value": ":11"
                  },
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "1000x720"
                  },
                  {
                    "ref": {
                      "input": "window_top_offset"
                    },
                    "value": 48
                  },
                  {
                    "ref": {
                      "input": "startup_timeout"
                    },
                    "value": 120.0
                  },
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "session-logs"
                  }
                ]
              },
              {
                "key": "no-fit",
                "doc": "Use the minimum desktop with automatic fitting disabled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "640x480"
                  },
                  {
                    "ref": {
                      "input": "no_fit_window"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_password"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "password",
                "doc": "Show how to supply a fictional password; replace it at execution time.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "password"
                    },
                    "value": "synthetic-example-only"
                  },
                  {
                    "ref": {
                      "input": "url_host"
                    },
                    "value": "127.0.0.1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-empty",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bind_address"
                          },
                          "value": "127.0.0.1"
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "upstream"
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
                          "input": "help"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "graph",
            "label": "Open a graph in the browser desktop",
            "doc": "Prepare graph.gfa in the backend working directory; it is a GFA graph, not a staged string resource. Set bind_address and upstream=[load,graph.gfa,--draw]. All supervisor prerequisites and untested GUI boundaries of this entry apply.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bind_address"
              },
              {
                "input": "upstream"
              }
            ],
            "common": [
              {
                "input": "bind_address"
              },
              {
                "input": "upstream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare graph.gfa in the backend working directory; it is a GFA graph, not a staged string resource. Set bind_address and upstream=[load,graph.gfa,--draw]. All supervisor prerequisites and untested GUI boundaries of this entry apply.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "upstream"
                    },
                    "value": [
                      "load",
                      "graph.gfa",
                      "--draw"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-graph",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bind_address"
                          },
                          "value": "127.0.0.1"
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "upstream"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "upstream"
                          },
                          "min": 3
                        },
                        {
                          "op": "contains",
                          "ref": {
                            "input": "upstream"
                          },
                          "value": "load"
                        },
                        {
                          "op": "contains",
                          "ref": {
                            "input": "upstream"
                          },
                          "value": "--draw"
                        }
                      ]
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
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Starting/readiness messages, printed URL/tunnel instructions and log directory. Caught startup/supervision errors and component log tails normally go to stdout with stderr fallback. These are service status, not graph data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argparse option errors go to stderr and return 2. stdout failures fall back to stderr for service messages; inspect both streams. GUI lifecycle has not been run here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "session",
            "label": "Foreground browser session and private logs",
            "doc": "Start a foreground supervised noVNC session with Xvfb, twm, x11vnc, websockify and BandageNG. The caller must arrange the backend filesystem, a writable working directory, Linux /proc visibility, free display/ports and an external browser. CWL and this form do not publish container ports, create SSH tunnels, detach a service or open a browser. Native default has no password. The bind address defaults to 127.0.0.1 when APPTAINER_CONTAINER or SINGULARITY_CONTAINER has a nonempty value, otherwise 0.0.0.0; examples explicitly choose 127.0.0.1. For a container, follow the tagged deployment instructions for host-loopback mapping and a compatible container bind address; host-port and url-host only change the printed URL. A log message saying starting is not readiness. A unique private session directory holds component logs, child PIDs and GUI state. Normal cleanup without explicit log-dir removes it; explicit log-dir or service failure preserves top-level diagnostics while cleaning private runtime subdirectories. Cleanup guards can retain objects. Status, caught service startup/supervision errors and component log tails normally go to stdout, with stderr fallback when stdout is unavailable; argparse option errors go to stderr. The supervisor intends to stop its children on SIGINT/TERM and returns 130/143; SIGHUP is handled as TERM. Other components are checked before accepting a normal application exit. Actual GUI, signal cleanup, browser interaction and three backends have not been validated by this catalog work. Only help and parameter rejection were run. No Logan/network download is an offline example.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "query-help",
            "label": "Launcher help",
            "doc": "Read the launcher's usage and options on stdout. This query does not start the service.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/gui-help/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/gui-help/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.11.1-r1/rev-1/native-help-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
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
      "label": "Run the packaged self-checks",
      "doc": "This is a release-maintainer self-check helper, not graph analysis. Choose exactly one named mode. No input data is required; modes generate their own fixtures. The helper removes its own temporary directory and stops its own stored child PID on exit. GUI modes reserve their stated ports/display and intentionally stop or fail their own session. Do not interpret helper identity checks as scientific acceptance or cross-backend GUI validation. This catalog ran buildtime, identity, connected-component, numeric-depth and gui-errors; no GUI session mode was run.",
      "baseCommand": [
        "taf-bandage-ng",
        "bandage-ng-smoke"
      ],
      "inputs": [
        {
          "id": "mode",
          "label": "Self-check mode",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "buildtime",
                "identity",
                "connected-component",
                "numeric-depth",
                "gui-session-term",
                "gui-startup-interrupt",
                "gui-errors",
                "wm-startup-failure",
                "wm-runtime-failure"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 800
          },
          "doc": "Purpose: Select one release self-check.\nValue: One case-sensitive value: buildtime, identity, connected-component, numeric-depth, gui-session-term, gui-startup-interrupt, gui-errors, wm-startup-failure, wm-runtime-failure.\nIf omitted: Print usage and return 2; no mode is selected automatically.\nConditions: GUI modes require free fixed ports/displays and a suitable Linux GUI runtime. buildtime: Check executable presence, versions, native/helper help and upstream source/license markers. identity: Also check the advertised runtime dependencies and pinned upstream metadata; no graph data is required. connected-component: Create a tiny graph, run info/reduce/image and check its connected-component output. numeric-depth: Create a tiny graph and check normalized integer/floating DP/dp values. gui-session-term: Create a private GUI session on HTTP/VNC 5817/5917 and display :17, check starting/readiness messages, HTTP access and window title/geometry, then send TERM and check session/display cleanup. gui-startup-interrupt: Start a private GUI on 5818/5918 and display :18, interrupt startup and check cleanup. gui-errors: Check rejected GUI argument combinations without establishing a successful desktop session. wm-startup-failure: Inject a failing window-manager executable for a private session on 5819/5919 and display :19, then check failure cleanup. wm-runtime-failure: Start a private session on 5820/5920 and display :20, kill its own window manager and check the supervisor response.\nExample: numeric-depth"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Mode-dependent check output; some passing modes are silent.",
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
          "doc": "Mode-dependent check output; some passing modes are silent."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Unknown/missing mode prints usage and returns 2. Failure diagnostics include bounded temporary log excerpts before cleanup."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Only stdout is collected by standard CWL here. Retrieve named result files, directories and stderr separately; result cards are descriptions, not collection rules."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md"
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
        "rules": [],
        "scenarios": [
          {
            "key": "buildtime",
            "label": "Check buildtime",
            "doc": "Check executable presence, versions, native/helper help and upstream source/license markers. No user data input. Explicitly select mode=buildtime. This mode ran in the offline fixed release.",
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
                "doc": "Check executable presence, versions, native/helper help and upstream source/license markers. No user data input. Explicitly select mode=buildtime. This mode ran in the offline fixed release.",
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
                    "value": "buildtime"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-buildtime",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "buildtime"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "identity",
            "label": "Check identity",
            "doc": "Also check the advertised runtime dependencies and pinned upstream metadata; no graph data is required. No user data input. Explicitly select mode=identity. This mode ran in the offline fixed release.",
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
                "doc": "Also check the advertised runtime dependencies and pinned upstream metadata; no graph data is required. No user data input. Explicitly select mode=identity. This mode ran in the offline fixed release.",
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
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "identity"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "connected-component",
            "label": "Check connected-component",
            "doc": "Create a tiny graph, run info/reduce/image and check its connected-component output. No user data input. Explicitly select mode=connected-component. This mode ran in the offline fixed release.",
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
                "doc": "Create a tiny graph, run info/reduce/image and check its connected-component output. No user data input. Explicitly select mode=connected-component. This mode ran in the offline fixed release.",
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
                    "value": "connected-component"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-connected-component",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "connected-component"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "numeric-depth",
            "label": "Check numeric-depth",
            "doc": "Create a tiny graph and check normalized integer/floating DP/dp values. No user data input. Explicitly select mode=numeric-depth. This mode ran in the offline fixed release.",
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
                "doc": "Create a tiny graph and check normalized integer/floating DP/dp values. No user data input. Explicitly select mode=numeric-depth. This mode ran in the offline fixed release.",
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
                    "value": "numeric-depth"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-numeric-depth",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "numeric-depth"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "gui-session-term",
            "label": "Check gui-session-term",
            "doc": "Create a private GUI session on HTTP/VNC 5817/5917 and display :17, check starting/readiness messages, HTTP access and window title/geometry, then send TERM and check session/display cleanup. No user data input. Explicitly select mode=gui-session-term. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                "doc": "Create a private GUI session on HTTP/VNC 5817/5917 and display :17, check starting/readiness messages, HTTP access and window title/geometry, then send TERM and check session/display cleanup. No user data input. Explicitly select mode=gui-session-term. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                    "value": "gui-session-term"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gui-session-term",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "gui-session-term"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "gui-startup-interrupt",
            "label": "Check gui-startup-interrupt",
            "doc": "Start a private GUI on 5818/5918 and display :18, interrupt startup and check cleanup. No user data input. Explicitly select mode=gui-startup-interrupt. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                "doc": "Start a private GUI on 5818/5918 and display :18, interrupt startup and check cleanup. No user data input. Explicitly select mode=gui-startup-interrupt. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                    "value": "gui-startup-interrupt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gui-startup-interrupt",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "gui-startup-interrupt"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "gui-errors",
            "label": "Check gui-errors",
            "doc": "Check rejected GUI argument combinations without establishing a successful desktop session. No user data input. Explicitly select mode=gui-errors. This mode ran in the offline fixed release.",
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
                "doc": "Check rejected GUI argument combinations without establishing a successful desktop session. No user data input. Explicitly select mode=gui-errors. This mode ran in the offline fixed release.",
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
                    "value": "gui-errors"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gui-errors",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "gui-errors"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "wm-startup-failure",
            "label": "Check wm-startup-failure",
            "doc": "Inject a failing window-manager executable for a private session on 5819/5919 and display :19, then check failure cleanup. No user data input. Explicitly select mode=wm-startup-failure. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                "doc": "Inject a failing window-manager executable for a private session on 5819/5919 and display :19, then check failure cleanup. No user data input. Explicitly select mode=wm-startup-failure. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                    "value": "wm-startup-failure"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-wm-startup-failure",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "wm-startup-failure"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "wm-runtime-failure",
            "label": "Check wm-runtime-failure",
            "doc": "Start a private session on 5820/5920 and display :20, kill its own window manager and check the supervisor response. No user data input. Explicitly select mode=wm-runtime-failure. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                "doc": "Start a private session on 5820/5920 and display :20, kill its own window manager and check the supervisor response. No user data input. Explicitly select mode=wm-runtime-failure. This mode was source-reviewed only; its GUI/service behavior was not run here.",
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
                    "value": "wm-runtime-failure"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-wm-runtime-failure",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "wm-runtime-failure"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "mode"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
                  "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Mode-dependent check output; some passing modes are silent.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Unknown/missing mode prints usage and returns 2. Failure diagnostics include bounded temporary log excerpts before cleanup.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          },
          {
            "key": "check",
            "label": "Self-check status",
            "doc": "Inspect the exit status and diagnostics. Temporary fixtures/logs are removed; stdout/stderr captures remain. A mode passing proves only its own assertions.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/README.md",
              "https://github.com/asl/BandageNG/blob/5004d97569995dfbdc58a28c773f1a085a238bdf/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:0224bb00f545057ef6fbe18217e3f72e56b9dff11028de4e7d55ca6bc177d828"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "All fields and selected tasks below are explicit. Advanced options, filesystem existence/content, string syntax and cross-field numerical comparisons remain outside these finite rules. No scientific or GUI certification is implied."
        }
      }
    },
    {
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the package help",
      "doc": "Invoke taf-bandage-ng --help with an empty CWL job. Read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-bandage-ng",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout."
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
        "basis": "The fixed launcher handles --help before invoking the App.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --help."
          ],
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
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
            "label": "Read the package help",
            "doc": "Invoke taf-bandage-ng --help with an empty CWL job. Read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with bandage-ng 2026.11.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the package version",
      "doc": "Invoke taf-bandage-ng --version with an empty CWL job. Read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-bandage-ng",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout."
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
        "basis": "The fixed launcher handles --version before invoking the App.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --version."
          ],
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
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
            "doc": "Invoke taf-bandage-ng --version with an empty CWL job. Read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 2026.11.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    },
    {
      "id": "#package-compile",
      "class": "CommandLineTool",
      "label": "Print the generated launcher script",
      "doc": "Invoke taf-bandage-ng --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-bandage-ng",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the generated shell script for the default invocation in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "This host query reads no stdin."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the generated shell script for the default invocation in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper errors remain in stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Optional native invocation arguments after --compile can be supplied on the command line. The CWL example prints the script for the default invocation."
        ],
        "missingOutputs": [
          "Standard error remains in the runner log. Inspect the declared result locations for other files."
        ],
        "basis": "The fixed launcher handles --compile before invoking the App."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-22",
          "scope": [
            "Tagged launcher and package help for --compile."
          ],
          "evidence": "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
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
            "label": "Print the generated launcher script",
            "doc": "Invoke taf-bandage-ng --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
                "doc": "Submit {} and read the generated shell script for the default invocation in capture.stdout.",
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
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the generated shell script for the default invocation in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/9e4c65b33cef10e32ee38930002bb6ab4e0d2ae8/target/taf-bandage-ng-v2026.11.1-r1"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "The fixed host query needs no data. Stdout is captured and diagnostics remain in the runner log."
        }
      }
    }
  ]
}
