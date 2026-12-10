{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 5,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The tagged bandage-ng 2026.6.1-r1 release supplies BandageNG and its native subcommands, together with the release-specific bandage-ng launcher, GUI and smoke helpers. This descriptor contains 12 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/bandage-ng",
    "name": "bandage-ng",
    "version": "2026.6.1-r1",
    "command": "taf-bandage-ng"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a native graph task",
      "doc": "The public native executable is BandageNG. Use info for graph metrics; reduce for a selected GFA; image for PNG/JPG/SVG; layout for coordinates; querypaths for local BLAST query paths; load for an existing Qt desktop. Without a subcommand it opens the desktop GUI. Use bandage-ng-gui for the separate browser session. The outer taf-bandage-ng package launcher is not a subcommand alias: keep BandageNG before info/image/etc in command mode. The raw root help/version does not create a GUI. Global rendering/search options are modeled only in selected subcommand forms.",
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
          "doc": "Purpose: Print 2026.6.1, independently of the package revision.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --color, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --draw, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --gfapaths, --height, --hitsfasta, --ifilter, --iter, --jumps-as-links, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --pathfasta, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --tsv, --unicolneg, --unicolpos, --unicolspe, --width. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Print 2026.6.1, independently of the package revision. No data input or analysis output is involved.",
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
                "doc": "Print 2026.6.1, independently of the package revision. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native diagnostics; Qt requires a suitable desktop for interactive use.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "desktop",
            "label": "Desktop GUI",
            "doc": "Bare BandageNG opens Qt in an existing X desktop. The caller supplies DISPLAY and working data paths. No GUI or display forwarding was validated here.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "doc": "This helper has its own help and version banner, then execs BandageNG. No arguments or the load subcommand require DISPLAY and return 2 when it is absent. Other CLI subcommands forward to BandageNG. Use the separate typed native subcommand entries to construct those calls. bandage-ng load --help and bandage-ng --helpall are rejected without DISPLAY; BandageNG load --help is the non-GUI query path.",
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
          "doc": "Purpose: Print BandageNG 2026.6.1.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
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
          "Native global options and subcommand operands are described on the corresponding BandageNG entries; this helper form models its own queries and bare desktop launch."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "version",
            "label": "Read helper version",
            "doc": "Print BandageNG 2026.6.1. No data input or analysis output is involved.",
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
                "doc": "Print BandageNG 2026.6.1. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing DISPLAY diagnostic returns 2 for direct GUI paths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "desktop",
            "label": "Guarded desktop",
            "doc": "With a configured DISPLAY, open the native desktop in the foreground. This does not start the noVNC supervisor.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "doc": "Open one graph in an existing Qt desktop. --draw also lays it out immediately. Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. No GUI session was run by this catalog work.",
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "open",
            "label": "Load a graph into the desktop",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and an external usable DISPLAY. Optional draw=true requests immediate layout; otherwise use the GUI controls. GUI execution is untested.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and an external usable DISPLAY. Optional draw=true requests immediate layout; otherwise use the GUI controls. GUI execution is untested.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "desktop"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "desktop",
            "label": "Graph desktop",
            "doc": "An interactive Qt window; caller supplies a usable DISPLAY. Saving through the GUI is a separate user action, not a named CLI output.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "doc": "Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Read the extended option listing on stdout. No graph statistics are produced. Outside these queries: Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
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
          "doc": "The command prints usage and options on stdout. No analysis result is produced. Read the extended option listing on stdout. No graph statistics are produced. Outside these queries: Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation."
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --pathnodes, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "query-helpall"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "human",
            "label": "Read graph metrics",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and leave tsv off. Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and leave tsv off. Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "tsv",
            "label": "Read one machine-oriented metric row",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and enable tsv. Preserve the field order stated in this entry; no header is written.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and enable tsv. Preserve the field order stated in this entry; no header is written.",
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
              },
              {
                "key": "gzip",
                "doc": "Read a gzip-compressed GFA whose decompressed last record ends with a newline.",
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
                      "location": "graph.gfa.gz"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read graph statistics from stdout. Human output has nineteen labeled metrics; --tsv emits one headerless row with twenty fields: input path; node count; edge count; minimum overlap; maximum overlap; total length; total length without overlaps; dead ends; dead-end percentage; connected components; largest component length; orphan-node total length; node N50; shortest node; lower quartile node length; median node length; upper quartile node length; longest node; median depth; estimated sequence length. Lengths are bases and percentage includes a percent sign. N50 describes graph nodes, not an assembled contig set. Normally positive/complement pairs count once; however self-reverse-complement nodes are stored twice and can inflate counts and lengths in this release. The two-S/one-L palindrome fixture reports three nodes and two edges, while its nonpalindrome control reports two and one. Dead-end percentage is 100*dead_ends/(2*reported_node_count); an empty graph yields nan%. Depth median is weighted by node length. Total length without overlaps subtracts the maximum adjacent overlap once per counted positive node, not once per L row. Estimated sequence length sums trailing-overlap-adjusted node length times round(depth/median_depth); median zero yields zero. It is a heuristic, not a measured genome length. The nonpalindrome four-node fixture has lengths 8,8,8,4 and parsed depths 0,3.5,7,0: median depth 3.5 and estimate 24, not total length 28. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. Compare the original GFA S/L/depth fields with the raw stdout or TSV, including stderr; a successful exit does not certify GFA validity or correct biological interpretation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "query-help",
            "label": "Usage on standard output",
            "doc": "The command prints usage and options on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/info-help/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/info-help/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/observations.json"
            ]
          },
          {
            "key": "query-helpall",
            "label": "Extended command help",
            "doc": "Read the extended option listing on stdout. No graph statistics are produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/info-helpall/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/info-helpall/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/observations.json"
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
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
                "aroundblast",
                "depthrange"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select all nodes (entire), a node neighborhood (aroundnodes), a BLAST-hit neighborhood (aroundblast), or a depth interval (depthrange).\nValue: One case-sensitive value: entire, aroundnodes, aroundblast, depthrange.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundblast requires query; depthrange requires both explicit limits. Numeric native aliases 0,1,4,5 are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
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
            "position": 50,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose node identifiers for a neighborhood.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is empty, despite help displaying [0].\nConditions: Required for aroundnodes. Empty or whitespace-only seeds select no nodes; names must exist in the graph.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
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
            "position": 60,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to node seeds. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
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
            "position": 70,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or BLAST hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundblast.\nExample: 1",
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
            "position": 80,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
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
            "position": 90,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "BLAST query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences with nucleotide or protein FASTA before choosing the displayed region.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundblast; otherwise no automatic search is requested.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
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
            "position": 110,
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
            "position": 120,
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
            "position": 130,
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
            "position": 140,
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
            "position": 150,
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
            "position": 160,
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
            "position": 170,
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
            "position": 180,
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --jumps-as-links, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                "input": "nodes"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "blast-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: blast scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundblast"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "svg",
            "label": "Render a vector graph",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a lowercase .svg output. Verify the SVG itself; exit 0 can accompany a missing file. Optional label/color settings use colors.csv with a header node,color and rows such as 1,red.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give a lowercase .svg output. Verify the SVG itself; exit 0 can accompany a missing file. Optional label/color settings use colors.csv with a header node,color and rows such as 1,red.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "artifact",
            "label": "Named image output",
            "doc": "Render the graph to a lowercase .png, .jpg or .svg filename. Existing files can be replaced. Raster output checks image saving, but SVG can exit 0 with QPainter errors and no file when the parent is missing. Verify a nonempty parseable file. Image layout is a visualization, not genomic coordinates or scientific validation.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "doc": "Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. If only ignored integer DP tags exist, no depth tag is exported. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.",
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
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
          "doc": "Purpose: Choose the destination of the reduce result.\nValue: A backend output pathname or prefix, not an existing File input.\nIf omitted: Required for data processing.\nConditions: Use an existing writable parent and a path distinct from inputs. Existing outputs may be replaced. Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. If only ignored integer DP tags exist, no depth tag is exported. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.\nExample: subset.gfa"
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
                "aroundblast",
                "depthrange"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select all nodes (entire), a node neighborhood (aroundnodes), a BLAST-hit neighborhood (aroundblast), or a depth interval (depthrange).\nValue: One case-sensitive value: entire, aroundnodes, aroundblast, depthrange.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundblast requires query; depthrange requires both explicit limits. Numeric native aliases 0,1,4,5 are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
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
            "position": 50,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose node identifiers for a neighborhood.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is empty, despite help displaying [0].\nConditions: Required for aroundnodes. Empty or whitespace-only seeds select no nodes; names must exist in the graph.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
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
            "position": 60,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to node seeds. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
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
            "position": 70,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or BLAST hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundblast.\nExample: 1",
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
            "position": 80,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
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
            "position": 90,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "BLAST query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences with nucleotide or protein FASTA before choosing the displayed region.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundblast; otherwise no automatic search is requested.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --lengths, --linear, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                "input": "nodes"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "blast-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: blast scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundblast"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "artifact",
            "label": "Named reduce output",
            "doc": "Save selected nodes and links as GFA. Omitted scope means entire. A lowercase .gfa suffix is appended if missing; existing files can be replaced. The export normalizes a selected graph; it is not lossless GFA round-tripping. W records are not retained. P paths are copied without clipping to the selected nodes: selecting only S 1 can still write P locus 1+,2+,3+, leaving references to absent S 2 and S 3. Do not assume the result is a self-consistent subgraph; check that every exported P segment references an exported S before downstream use. A missing sequence S unknown * LN:i:100 is exported with LN:i:1 in this release. If only ignored integer DP tags exist, no depth tag is exported. A self-reverse-complement sequence can be stored under both orientation keys and exported twice with the same S identifier. Inspect original and exported S/L/P/W records, IDs, sequences, lengths, overlaps and depth tags before downstream use.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "doc": "Search a graph with a named nucleotide or protein FASTA using local BLAST; write <prefix>.tsv and optionally separate FASTA files. The TSV has fourteen columns: Query, Path, Length, Query start/end, Query covered by path/hits, Mean hit identity, Total hit mismatches/gap opens, Relative length, Length discrepancy, E-value product and Sequence or Sequence ID. Coordinates are one-based inclusive query positions; coverage and relative length are fractions/ratios, not percentages. In this version Mean hit identity is N/A even for a confirmed perfect 480-base hit because of the native output formatter. N/A does not imply no hit or low identity. Preserve original GFA, query FASTA and TSV/FASTA for interpretation. With no accepted paths the table is header-only and requested FASTAs are empty. Existing selected outputs are rejected. A missing output parent can yield exit 0, a success-looking Results message and no files; check stderr and every expected artifact. The global --query flag is forbidden here because the query FASTA is positional.",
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
        },
        {
          "id": "queries",
          "label": "Query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 810,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the nucleotide or protein sequences to search in the assembly graph.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta"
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
          "id": "pathfasta",
          "label": "Write path FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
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
            "position": 60,
            "prefix": "--hitsfasta"
          },
          "doc": "Purpose: Write BLAST-hit sequences in accepted paths to <out>_hits.fasta.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: This additional output/search mode is disabled.\nConditions: No additional known condition.\nExample: Enable --hitsfasta.",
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
            "position": 70,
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
            "position": 80,
            "prefix": "--pathnodes"
          },
          "doc": "Purpose: Limit the number of graph nodes in each candidate BLAST query path.\nValue: Integer 1 through 50.\nIf omitted: Native value is 6.\nConditions: This is a path-search bound, not a required input node count.\nExample: 6",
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
            "position": 90,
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --distance, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --iter, --jumps-as-links, --lengths, --linear, --linkwidth, --maxdepth, --maxevprod, --maxlendis, --maxpatlen, --mindepth, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatlen, --names, --noaa, --nodelen, --nodes, --nodewidth, --nodseglen, --outcol, --outline, --partial, --qcfilter, --query, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --scope, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "inline",
            "label": "Search paths and keep sequences in TSV",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare query.fasta matching search.gfa; set graph, queries and out. Leave pathfasta off. The result is matches.tsv with embedded sequences; this is graph-path search, not whole-genome alignment validation.",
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
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare query.fasta matching search.gfa; set graph, queries and out. Leave pathfasta off. The result is matches.tsv with embedded sequences; this is graph-path search, not whole-genome alignment validation.",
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
                "key": "select-inline",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "fasta",
            "label": "Search paths and export FASTA",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph/query FASTA, set out, and enable pathfasta. matches.tsv references IDs in matches_paths.fasta. Optional hitsfasta adds matches_hits.fasta; empty FASTAs mean no accepted paths.",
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
                "input": "pathfasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph/query FASTA, set out, and enable pathfasta. matches.tsv references IDs in matches_paths.fasta. Optional hitsfasta adds matches_hits.fasta; empty FASTAs mean no accepted paths.",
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
                "key": "select-fasta",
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
                            "input": "pathfasta"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "matches"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "matches",
            "label": "Query-path result files",
            "doc": "Search a graph with a named nucleotide or protein FASTA using local BLAST; write <prefix>.tsv and optionally separate FASTA files. The TSV has fourteen columns: Query, Path, Length, Query start/end, Query covered by path/hits, Mean hit identity, Total hit mismatches/gap opens, Relative length, Length discrepancy, E-value product and Sequence or Sequence ID. Coordinates are one-based inclusive query positions; coverage and relative length are fractions/ratios, not percentages. In this version Mean hit identity is N/A even for a confirmed perfect 480-base hit because of the native output formatter. N/A does not imply no hit or low identity. Preserve original GFA, query FASTA and TSV/FASTA for interpretation. With no accepted paths the table is header-only and requested FASTAs are empty. Existing selected outputs are rejected. A missing output parent can yield exit 0, a success-looking Results message and no files; check stderr and every expected artifact. The global --query flag is forbidden here because the query FASTA is positional.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
          "doc": "Purpose: Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for the selected data task; help queries need no input file.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: graph.gfa"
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
                "aroundblast",
                "depthrange"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--scope"
          },
          "doc": "Purpose: Select all nodes (entire), a node neighborhood (aroundnodes), a BLAST-hit neighborhood (aroundblast), or a depth interval (depthrange).\nValue: One case-sensitive value: entire, aroundnodes, aroundblast, depthrange.\nIf omitted: Native scope is entire; no default is inserted by this description.\nConditions: aroundnodes requires nodes; aroundblast requires query; depthrange requires both explicit limits. Numeric native aliases 0,1,4,5 are not offered by this form.\nExample: aroundnodes",
          "taffish:cli": {
            "origin": "local",
            "long": "--scope"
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
            "position": 50,
            "prefix": "--nodes",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose node identifiers for a neighborhood.\nValue: One comma-separated string of identifiers; exact matching is native default.\nIf omitted: Native value is empty, despite help displaying [0].\nConditions: Required for aroundnodes. Empty or whitespace-only seeds select no nodes; names must exist in the graph.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--nodes"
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
            "position": 60,
            "prefix": "--partial"
          },
          "doc": "Purpose: Use partial rather than exact node-name matching.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Native node-name matching is exact.\nConditions: Applies to node seeds. The opposite --exact flag is not a synonym and is left outside this form.\nExample: Enable --partial.",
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
            "position": 70,
            "prefix": "--distance"
          },
          "doc": "Purpose: Include graph nodes this many steps from the starting nodes or BLAST hits.\nValue: Integer node steps from 0 through 100.\nIf omitted: Native value is 0.\nConditions: Used for aroundnodes/aroundblast.\nExample: 1",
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
            "position": 80,
            "prefix": "--mindepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 10, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 3.0",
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
            "position": 90,
            "prefix": "--maxdepth"
          },
          "doc": "Purpose: Select nodes whose parsed depth lies within the inclusive interval. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs.\nValue: A finite depth value from 0 through 1000000.\nIf omitted: Native stored setting is 100, but depthrange requires this option explicitly.\nConditions: Both depthrange limits must be supplied; minimum must not exceed maximum. The cross-field comparison is not expressible in this draft rule language. Other scopes can still reject contradictory explicitly supplied limits.\nExample: 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdepth"
          }
        },
        {
          "id": "query",
          "label": "BLAST query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "prefix": "--query",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Search graph sequences with nucleotide or protein FASTA before choosing the displayed region.\nValue: An existing input file visible to the backend. A suffix alone does not validate its contents.\nIf omitted: Required for aroundblast; otherwise no automatic search is requested.\nConditions: Prepare the format and companion resources described by the selected task. The runner must stage or bind the file.\nExample: query.fasta",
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
            "position": 110,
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
            "position": 120,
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
          "Not modeled as typed fields in this entry: --aa, --alfilter, --blasthits, --blastp, --bsfilter, --centre, --colormap, --colour, --csv, --deppower, --depth, --depvalhi, --depvallow, --depwidth, --double, --doubsep, --edgecol, --edgelen, --edgewidth, --evfilter, --exact, --fontsize, --ifilter, --jumps-as-links, --lengths, --linkwidth, --maxevprod, --maxlendis, --maxpatlen, --minhitcov, --minlendis, --minmeanid, --minnodlen, --minpatcov, --minpatlen, --names, --noaa, --nodelen, --nodewidth, --nodseglen, --outcol, --outline, --pathnodes, --qcfilter, --ranligneg, --ranligpos, --ranopaneg, --ranopapos, --ransatneg, --ransatpos, --selcol, --single, --singlearr, --textcol, --toutcol, --toutline, --unicolneg, --unicolpos, --unicolspe, --version. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                "input": "nodes"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "blast-scope-needs-query",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query"
              }
            },
            "doc": "Native requirement: blast scope needs query.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "entire",
            "label": "Process the entire graph",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Supply graph and the stated output; leave scope omitted or entire. Inspect artifact and stderr after completion.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "neighbors",
            "label": "Process a node neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Give nodes=1 and distance=1 to include that seed and its immediate neighbors. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "depth",
            "label": "Process a depth interval",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Set both inclusive limits; this selects stored node depth, not a freshly measured coverage track. Inspect artifact; verify selected node IDs against the original graph.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "blast",
            "label": "Process a BLAST-hit neighborhood",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                "input": "query"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Prepare graph sequences and a matching nucleotide/protein query FASTA. The bundled local BLAST tools are required; no remote search is used. Inspect artifact; verify selected node IDs against the original graph.",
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
                          "op": "eq",
                          "ref": {
                            "input": "scope"
                          },
                          "value": "aroundblast"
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "polylines",
            "label": "Save complete layout polylines",
            "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Choose a lowercase .layout output for JSON polylines; TSV stores only the first point. These coordinates are for drawing. Use an existing writable parent; output can be replaced.",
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
                "doc": "Use one existing assembly graph, preferably plain .gfa or gzip .gfa.gz with explicit S sequences, L orientations/overlaps and floating-point DP/dp depth tags. This release reads DP/dp/ka only as floating-point tags: DP:i, dp:i and ka:i are ignored, leaving depth zero unless a later supported tag supplies it. It accepts DP:f/dp:f/ka:f, then rd:i as rd+1, then KC:i/RC:i/FC:i as count divided by sequence length, in that precedence order. For the same four-node fixture, changing DP:i:42 and DP:i:2 to DP:f:42 and DP:f:2 changes median depth from 3.5 to 7 and estimated length from 24 to 64. Depth filters and labels use these parsed values, so inspect original GFA tag types before interpreting results. This description does not repair or convert inputs. This release supports other native graph formats, but the typed examples and data observations here use GFA. Do not use a FASTA sequence file as though it were an assembly graph. No stdin is consumed. Terminate every GFA record with a newline, including the last record. Without a final newline the parser drops the last byte; the tested final L record loses the M in its 0M overlap, prints a CIGAR parsing error, and is skipped even though info/reduce exit 0. The three-node/two-edge fixture then reports three nodes and only one edge in both plain and gzip input. Check the original file ending and raw stderr, then compare the actual S/L records and counts. GFA parsing can skip invalid lines, print a parsing error and still exit 0 with an empty or partial graph; inspect stderr and the original records. Choose a lowercase .layout output for JSON polylines; TSV stores only the first point. These coordinates are for drawing. Use an existing writable parent; output can be replaced.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "artifact"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Errors and native warnings. Inspect this stream even when the exit code is zero; parsing and SVG/querypaths write failures can otherwise be missed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "artifact",
            "label": "Named layout output",
            "doc": "Write graph layout coordinates, replacing an existing output. Lowercase .layout is a JSON object mapping oriented node IDs to arrays of [x,y] points; .tsv is headerless oriented-node, x, y with only the first point of each polyline. Row order and layout can vary. These are drawing coordinates, not sequence positions. Missing output parents yield an error on stdout and exit 1.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
      "label": "Start a browser session",
      "doc": "Start a foreground noVNC session with Xvfb, openbox, x11vnc, novnc_proxy and BandageNG. The caller must arrange the backend filesystem, a writable working directory and private HOME, free display/ports and an external browser. CWL and this form do not publish container ports, create SSH tunnels, detach a service or open a browser. HTTP is fixed to 0.0.0.0 and the helper adds no x11vnc localhost restriction; the default has no password. Arrange host-loopback port mapping or a trusted tunnel externally, following the tagged deployment instructions. host-port and url-host only change the printed URL, not listening or mapping. The starting message is printed before child startup and is not readiness. The helper creates HOME/.vnc and HOME/.config/BandageNG and writes/truncates fixed /tmp/bandage-ng-{xvfb,openbox,x11vnc,gui,novnc}.log files. Password mode writes HOME/.vnc/passwd and removes it during cleanup, so it can replace an existing password file; use an isolated HOME. It sleeps after Xvfb and BandageNG startup, checks only whether BandageNG is still alive after eight seconds, then waits on novnc_proxy. This does not continuously supervise every child or verify browser readiness. It intends to stop stored child PIDs on SIGINT/TERM and return 130/143. Actual GUI, cleanup, browser interaction and backend lifecycle were not run here. Tests cover help, early rejections and a byte-exact shell-parser prefix stopped before service side effects.",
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
          "doc": "Purpose: Read shell helper usage without starting a service.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--port",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the HTTP port for the fixed 0.0.0.0 listener.\nValue: A nonempty port token; normally a decimal service port.\nIf omitted: Native default is 5801.\nConditions: The helper passes this text without numeric/range validation. The caller must arrange a free reachable port.\nExample: 5811",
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
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--host-port",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change only the port printed in the browser URL and tunnel hint.\nValue: A nonempty port token.\nIf omitted: Native default is the HTTP port.\nConditions: Does not publish, map or listen on this port.\nExample: 15811",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          }
        },
        {
          "id": "vnc_port",
          "label": "VNC port",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--vnc-port",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the x11vnc listener and local bridge target port.\nValue: A nonempty port token; normally a decimal service port.\nIf omitted: Native default is 5901.\nConditions: The helper does not restrict x11vnc to localhost or reject equal HTTP/VNC ports. Free compatible ports are an external prerequisite.\nExample: 5911",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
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
            "position": 40,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the Xvfb display.\nValue: A nonempty display token; normally a colon and decimal display number.\nIf omitted: Native default is :1.\nConditions: The shell parser does not validate syntax or occupied displays; Xvfb must accept and obtain the display. Free it externally. \nExample: :11",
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
            "position": 50,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the virtual desktop dimensions.\nValue: A nonempty WIDTHxHEIGHT string in pixels, such as 1000x720.\nIf omitted: Native default is 1280x800.\nConditions: Only the presence of x is checked here; malformed dimensions can reach Xvfb. There is no helper window fitting or minimum fitted-size constraint.\nExample: 1000x720",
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
            "position": 60,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Change the host printed in the browser URL.\nValue: A nonempty host token, normally a hostname or address.\nIf omitted: Native default is 127.0.0.1.\nConditions: Does not change the listening address, create DNS, or route a connection. No hostname regex is enforced by this shell parser.\nExample: 127.0.0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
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
            "position": 70,
            "prefix": "--password",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Enable VNC password authentication.\nValue: A nonempty password; examples use a fictional placeholder.\nIf omitted: Native default is no password.\nConditions: Writes and later removes HOME/.vnc/passwd; use isolated HOME. Password text in argv may be visible to process inspection. If no_password is true, this form emits it later and clears the password. Native order is last-option-wins, not mutual exclusion.\nExample: synthetic-example-only",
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
            "position": 80,
            "prefix": "--no-password"
          },
          "doc": "Purpose: Clear any password selected earlier in the argv.\nValue: A switch taking no value; true emits it, false or null emits nothing.\nIf omitted: Without password the native mode is already unauthenticated.\nConditions: This form emits no_password after password, so enabling both selects no password. Native CLI users can reverse the order to select a password.\nExample: Enable --no-password.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-password"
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
          "doc": "Purpose: Forward ordered arguments to BandageNG after helper parsing.\nValue: An ordered string array, such as [\"load\",\"graph.gfa\",\"--draw\"].\nIf omitted: Open an empty native desktop.\nConditions: Each token is encoded separately. String paths must already be backend-visible; they do not stage File inputs. The form always uses -- to end helper parsing. The native helper also stops at the first unknown token and forwards the remainder, so unsupported helper options are not validated as such. Do not include shell operators or shell quoting in values.\nExample: [\"load\",\"graph.gfa\",\"--draw\"]",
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
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: Starting message, browser URL and tunnel hint only; these are status text, not graph data or proof of readiness.",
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
          "doc": "Read the launcher's usage and options on stdout. This query does not start the service. Outside these queries: Starting message, browser URL and tunnel hint only; these are status text, not graph data or proof of readiness."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing/empty values and invalid geometry go to stderr. Service errors and selected log excerpts also go to stderr; GUI lifecycle was not run here."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Forwarded native arguments are ordered tokens, not fully typed here. Geometry is checked only for the presence of x; the shell helper does not validate port numbers, equal ports, display syntax or hostname syntax. Downstream services may fail. Filesystem permissions, port/display availability and GUI readiness remain external conditions.",
          "Not modeled as typed fields in this entry: -p. Use the fixed native help; free-text passthrough does not validate these options."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md"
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
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "url_host"
              },
              {
                "input": "password"
              },
              {
                "input": "no_password"
              },
              {
                "input": "upstream"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "port-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "port"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "port"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: port nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "host_port-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "host_port"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: host_port nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "vnc_port-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "vnc_port"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: vnc_port nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
            "key": "display-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "display"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "display"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: display nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                    "input": "display"
                  }
                }
              ]
            }
          },
          {
            "key": "geometry-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "geometry"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "geometry"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: geometry nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                    "input": "geometry"
                  }
                }
              ]
            }
          },
          {
            "key": "url_host-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "url_host"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "url_host"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: url_host nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
                    "input": "url_host"
                  }
                }
              ]
            }
          },
          {
            "key": "password-nonempty",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "password"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "password"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Native requirement: password nonempty.",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read browser-session help",
            "doc": "Read shell helper usage without starting a service. No data input or analysis output is involved.",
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
                "doc": "Read shell helper usage without starting a service. No data input or analysis output is involved.",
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "query-help"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "empty",
            "label": "Start an empty browser desktop",
            "doc": "Prepare an isolated writable HOME, free ports/display, backend working files and external port mapping or tunnel. Leave upstream absent; the foreground helper prints a starting URL before startup. No browser or readiness check is supplied by this form. GUI execution remains untested.",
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
                "input": "vnc_port"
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
                "input": "no_password"
              },
              {
                "input": "password"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare an isolated writable HOME, free ports/display, backend working files and external port mapping or tunnel. Leave upstream absent; the foreground helper prints a starting URL before startup. No browser or readiness check is supplied by this form. GUI execution remains untested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              },
              {
                "key": "sizing",
                "doc": "Choose explicit ports, display and dimensions; arrange host mapping separately.",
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
                    "value": "5811"
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": "15811"
                  },
                  {
                    "ref": {
                      "input": "vnc_port"
                    },
                    "value": "5911"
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
                      "input": "url_host"
                    },
                    "value": "127.0.0.1"
                  }
                ]
              },
              {
                "key": "small",
                "doc": "Select a 640x480 screen without a helper fitting constraint.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "640x480"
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
                "doc": "Supply a fictional example password in an isolated HOME.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "password"
                    },
                    "value": "synthetic-example-only"
                  }
                ]
              },
              {
                "key": "clear-password",
                "doc": "Demonstrate the fixed argv order: no_password follows and clears password.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "password"
                    },
                    "value": "synthetic-example-only"
                  },
                  {
                    "ref": {
                      "input": "no_password"
                    },
                    "value": true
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "upstream"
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
                "doc": "To start an empty desktop, remove the native GUI arguments after -- and leave --help off. Use the graph-opening task if you want to load a graph at startup.",
                "evidence": [
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "graph",
            "label": "Open a graph in the browser desktop",
            "doc": "Prepare graph.gfa in the backend working directory plus the session prerequisites above. Set upstream=[load,graph.gfa,--draw]. The string path is not staged automatically. GUI behavior remains untested.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "upstream"
              }
            ],
            "common": [
              {
                "input": "upstream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare graph.gfa in the backend working directory plus the session prerequisites above. Set upstream=[load,graph.gfa,--draw]. The string path is not staged automatically. GUI behavior remains untested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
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
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
                  "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
                  "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
                  "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
                  "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Starting message, browser URL and tunnel hint only; these are status text, not graph data or proof of readiness.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing/empty values and invalid geometry go to stderr. Service errors and selected log excerpts also go to stderr; GUI lifecycle was not run here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "session",
            "label": "Foreground session and fixed log paths",
            "doc": "Start a foreground noVNC session with Xvfb, openbox, x11vnc, novnc_proxy and BandageNG. The caller must arrange the backend filesystem, a writable working directory and private HOME, free display/ports and an external browser. CWL and this form do not publish container ports, create SSH tunnels, detach a service or open a browser. HTTP is fixed to 0.0.0.0 and the helper adds no x11vnc localhost restriction; the default has no password. Arrange host-loopback port mapping or a trusted tunnel externally, following the tagged deployment instructions. host-port and url-host only change the printed URL, not listening or mapping. The starting message is printed before child startup and is not readiness. The helper creates HOME/.vnc and HOME/.config/BandageNG and writes/truncates fixed /tmp/bandage-ng-{xvfb,openbox,x11vnc,gui,novnc}.log files. Password mode writes HOME/.vnc/passwd and removes it during cleanup, so it can replace an existing password file; use an isolated HOME. It sleeps after Xvfb and BandageNG startup, checks only whether BandageNG is still alive after eight seconds, then waits on novnc_proxy. This does not continuously supervise every child or verify browser readiness. It intends to stop stored child PIDs on SIGINT/TERM and return 130/143. Actual GUI, cleanup, browser interaction and backend lifecycle were not run here. Tests cover help, early rejections and a byte-exact shell-parser prefix stopped before service side effects.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175"
            ]
          },
          {
            "key": "query-help",
            "label": "Launcher help",
            "doc": "Read the launcher's usage and options on stdout. This query does not start the service.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/README.md",
              "https://github.com/asl/BandageNG/blob/7c62642acacfe161fa85638fde52aad4a0eb6fc1/command_line/settings.cpp",
              "https://github.com/ncbi/ncbi-cxx-toolkit-public/blob/d33795cba5dc31558ada12e6bdedc6d591d05037/src/algo/blast/api/blast_options_handle.cpp",
              "https://ghcr.io/v2/taffish/bandage-ng/manifests/sha256:b0847d9e3cd2a4930ad93d64d30992a5a9a9e102ea9c958494c08940c6bd2175",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/gui-help/stdout.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/gui-help/stderr.txt",
              "../../../../../../logs/bio/tools/bandage-ng/2026.6.1-r1/rev-1/native-help-01/observations.json"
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
      "id": "#package-help",
      "class": "CommandLineTool",
      "label": "Read the package help",
      "doc": "Invoke taf-bandage-ng --help with an empty CWL job. Read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout. No input files or stdin are needed.",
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
          "doc": "Read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout.",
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
          "doc": "Read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
            "doc": "Invoke taf-bandage-ng --help with an empty CWL job. Read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with bandage-ng 2026.6.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
      "doc": "Invoke taf-bandage-ng --version with an empty CWL job. Read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout. No input files or stdin are needed.",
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
          "doc": "Read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout.",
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
          "doc": "Read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
            "doc": "Invoke taf-bandage-ng --version with an empty CWL job. Read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 2026.6.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
          "evidence": "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/docs/help.md",
              "https://github.com/taffish/bandage-ng/blob/48c9615310957395f2edb4ac2c1794b2449ca619/target/taf-bandage-ng-v2026.6.1-r1"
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
