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
  "taffish:entryBasis": "cuteSV 2.1.4 provides one installed upstream CLI. The host help, package version and compile query belong to taf-cutesv. Samtools, bgzip, tabix and Python have distinct identities. The package does not ship cuteFC.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cutesv",
    "name": "cutesv",
    "version": "2.1.4-r1",
    "command": "taf-cutesv"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a cuteSV task",
      "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read.",
      "baseCommand": [
        "taf-cutesv",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
          "type": "File",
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
          "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#discover",
            "#native-help",
            "#native-version",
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
            "label": "Choose a cuteSV task",
            "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read.",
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
                "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read.",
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
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaged usage and choose discovery for BAM or CRAM, a native program query, the package version, or a compiler preview. No input data are read.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the package version",
      "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v.",
      "baseCommand": [
        "taf-cutesv",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
          "type": "File",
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
          "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/version/stdout"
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
            "label": "Read the package version",
            "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v.",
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
                "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v.",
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
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the wrapper identity, package version including -r1, kind and repository to stdout. The short form is -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the wrapper runner",
      "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal.",
      "baseCommand": [
        "taf-cutesv",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
          "type": "File",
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
          "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This form previews the default runner. The terminal also accepts native arguments after --compile."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/compile/stdout"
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
            "label": "Preview the wrapper runner",
            "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal.",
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
                "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal.",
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
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the shell runner for the release default without executing cuteSV. Native command words can follow --compile at the terminal.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native option reference",
      "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required.",
      "baseCommand": [
        "taf-cutesv",
        "--",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
          "type": "File",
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
          "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout"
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
            "label": "Read the native option reference",
            "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required.",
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
                "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required.",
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
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the cuteSV 2.1.4 positional arguments and options. The explicit cuteSV -h form also reaches native help. No alignment or reference is required.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the upstream version",
      "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version.",
      "baseCommand": [
        "taf-cutesv",
        "--",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
          "type": "File",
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
          "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/version/stdout"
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
            "label": "Read the upstream version",
            "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version.",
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
                "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version.",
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
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print cuteSV 2.1.4 on stdout. The explicit cuteSV -v form gives the same upstream version.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or native argument errors appear in capture.stderr. These successful queries need no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/version/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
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
      "stderr": "capture.stderr"
    },
    {
      "id": "#discover",
      "class": "CommandLineTool",
      "label": "Discover structural variants from long-read alignments",
      "doc": "Call insertions, deletions, inversions, duplications and translocation breakends from coordinate-sorted indexed BAM or CRAM. Give the alignment, matching FASTA, VCF destination and an existing clean scratch directory in this order. Use the explicit cuteSV command before filenames. With the default route, a filename in first position is treated as a command; a leading option can instead follow the wrapper separator. The scoped discovery examples use synthetic data. The disabled -Ivcf request stops with an error; cuteFC is a separate project.",
      "baseCommand": [
        "taf-cutesv",
        "cuteSV"
      ],
      "inputs": [
        {
          "id": "input",
          "label": "Sorted long-read alignment",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the aligned reads from which cuteSV collects structural-variant evidence.\nValue: One coordinate-sorted BAM or CRAM, with a matching index. This form stages the alignment and any recognized companions.\nIf omitted: The native caller cannot start discovery without an alignment.\nConditions: Use explicit cuteSV before the first filename. BAM was tested with both appended and stem-based .bai or .csi; CRAM with appended and stem-based .crai. An absent index failed for both formats. Contig names and lengths must match the reference.\nExample: Use alignments.bam or alignments.cram with its own index.",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            },
            {
              "pattern": ".crai",
              "required": false
            },
            {
              "pattern": "^.crai",
              "required": false
            }
          ]
        },
        {
          "id": "reference",
          "label": "Matching reference FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply bases for VCF alleles and, for CRAM, the reference used to decode the reads.\nValue: One FASTA with the same contig identifiers and lengths as the alignment. Stage its matching .fai index.\nIf omitted: This positional argument is required in both BAM and CRAM discovery.\nConditions: The native BAM call built a missing .fai beside a writable FASTA. This form stages a prebuilt .fai for input directories that are read-only. CRAM requires the reference used for the alignment. A missing FASTA stops the call. A mismatched contig in the tested BAM also produced a worker error.\nExample: Use reference.fa beside reference.fa.fai.",
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "output",
          "label": "Destination VCF",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write discovered variants and the sample column to a named, plain-text VCF 4.2. A successful no-call result has a VCF header and zero data records.\nValue: One relative output filename or a path under an existing writable directory. The CWL runner collects the specific name entered here.\nIf omitted: The native caller requires an output position.\nConditions: An existing destination is truncated. Choose a fresh file apart from all inputs, captured streams and scratch products. Check the exit status before reading the INFO and sample columns. A reference-name error left a partial VCF containing only its header.\nExample: calls.vcf receives the variant records."
        },
        {
          "id": "work_dir",
          "label": "Writable scratch directory",
          "type": "string",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Tell the caller where to create per-worker signatures, cluster intermediates and per-contig VCF fragments.\nValue: Path text for an existing, writable, dedicated scratch directory. In a fresh CWL job, a single dot uses the isolated working directory.\nIf omitted: The caller requires the fourth argument and does not create a missing parent.\nConditions: Start in a clean directory using a simple path. Native cleanup can remove matching .sigs and .pickle files there. Existing results or signature files can stop a run. The CWL form passes the destination spelling directly and does not stage a user's data directory.\nExample: Use . inside an isolated job directory, or scratch in a native invocation after creating that empty directory."
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the size of the worker pools and influence how long contigs are divided.\nValue: A positive integer count of workers.\nIf omitted: The native parser uses 16.\nConditions: The signature reader pool uses at most the number of available tasks. Later pools use the requested count. Four workers completed the small one-contig example and produced the same call as one.\nExample: Use 1 for one worker or 4 to reproduce the four-worker example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 16."
          }
        },
        {
          "id": "batches",
          "label": "Fallback interval length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--batches"
          },
          "doc": "Purpose: Set the genomic segment size used for contigs that follow the fallback batching branch.\nValue: Positive integer length in reference bases.\nIf omitted: The native parser uses 10000000.\nConditions: Other contigs are split adaptively from mapped counts and worker count. This is a chunk length, not a number of chunks.\nExample: 4000 specifies a fallback segment length of 4000 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batches",
            "short": "-b"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 10000000."
          }
        },
        {
          "id": "sample",
          "label": "VCF sample name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--sample",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the last column name in the VCF header.\nValue: One sample identifier. Use a simple nonempty VCF-compatible name.\nIf omitted: The native sample column is named NULL, the literal four-letter string.\nConditions: This is a single-sample result. The sample name does not select reads in the BAM.\nExample: ToyDiploid labels the genotype column.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample",
            "short": "-S"
          },
          "taffish:nativeDefault": {
            "doc": "The native sample column is named NULL, the literal four-letter string."
          }
        },
        {
          "id": "retain_work_dir",
          "label": "Keep intermediate files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--retain_work_dir"
          },
          "doc": "Purpose: Preserve native signature and result directories, per-type pickles and the signature index after writing the VCF.\nValue: A switch taking no value.\nIf omitted: Normal cleanup removes signature and result intermediates after a successful run.\nConditions: Use an initially clean dedicated directory. Reusing the retained directory can fail on existing products.\nExample: Enable --retain_work_dir to inspect results and signatures.",
          "taffish:cli": {
            "origin": "local",
            "long": "--retain_work_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Normal cleanup removes signature and result intermediates after a successful run."
          }
        },
        {
          "id": "write_old_sigs",
          "label": "Write legacy signature tables",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--write_old_sigs"
          },
          "doc": "Purpose: Also write six legacy text tables in the scratch directory alongside the binary intermediates.\nValue: A switch taking no value.\nIf omitted: The caller writes its binary intermediates without the six legacy text tables.\nConditions: Add --retain_work_dir to keep these tables when the process finishes. With this flag alone, normal cleanup removes them.\nExample: Enable --write_old_sigs together with --retain_work_dir to recover DEL.sigs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_old_sigs"
          },
          "taffish:nativeDefault": {
            "doc": "The caller writes its binary intermediates without the six legacy text tables."
          }
        },
        {
          "id": "report_readid",
          "label": "Include supporting read identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--report_readid"
          },
          "doc": "Purpose: Add the RNAMES list to the INFO column of each reported variant.\nValue: A switch taking no value.\nIf omitted: VCF records omit INFO/RNAMES.\nConditions: For a call with twelve supporting deletion reads the test returned the twelve distinct read identifiers.\nExample: Enable --report_readid to inspect INFO/RNAMES.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_readid"
          },
          "taffish:nativeDefault": {
            "doc": "VCF records omit INFO/RNAMES."
          }
        },
        {
          "id": "ignore_sequence",
          "label": "Emit symbolic indel alleles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--ignore_sequence"
          },
          "doc": "Purpose: For insertions and deletions, replace base-resolved alleles with N and a symbolic ALT such as <DEL>.\nValue: A switch taking no value.\nIf omitted: Indels use reference and alternate sequence alleles where represented.\nConditions: The reference FASTA is still required. Breakend and other symbolic allele forms have their own representation.\nExample: Enable --ignore_sequence to write N and <DEL> for the fixture deletion.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore_sequence"
          },
          "taffish:nativeDefault": {
            "doc": "Indels use reference and alternate sequence alleles where represented."
          }
        },
        {
          "id": "max_split_parts",
          "label": "Split-alignment limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--max_split_parts"
          },
          "doc": "Purpose: Limit the number of split segments considered for a read during split-signature collection.\nValue: Integer segment count; -1 disables this limit.\nIf omitted: The native parser uses 7.\nConditions: The limit concerns split alignments. A simple CIGAR deletion can still be found without split segments.\nExample: -1 enables consideration of all split parts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_split_parts",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 7."
          }
        },
        {
          "id": "min_mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--min_mapq"
          },
          "doc": "Purpose: Apply the MAPQ cutoff when examining the primary alignment and its CIGAR evidence.\nValue: Integer mapping quality in MAPQ units; the cutoff itself is included.\nIf omitted: The native parser uses 20.\nConditions: Our primary reads have MAPQ 60. A cutoff of 61 produced a header with zero calls in the deletion test. For split reads with a qualifying primary, the shipped code resets the supplementary-segment MAPQ threshold to zero.\nExample: 61 filters all reads in the synthetic comparison.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_mapq",
            "short": "-q"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 20."
          }
        },
        {
          "id": "min_read_len",
          "label": "Minimum read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--min_read_len"
          },
          "doc": "Purpose: Ignore reads whose query sequence is shorter than the selected length.\nValue: Integer length in query bases; equality passes.\nIf omitted: The native parser uses 500.\nConditions: This threshold uses query length, which differs from the reference span across deletions.\nExample: 600 accepts a 600-base supporting read; 601 excludes it.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_read_len",
            "short": "-r"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 500."
          }
        },
        {
          "id": "merge_del_threshold",
          "label": "Within-read deletion merge distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--merge_del_threshold"
          },
          "doc": "Purpose: Join nearby deletion signals on the same read before clustering across reads.\nValue: Integer distance in bases.\nIf omitted: The native parser uses 0.\nConditions: This is distinct from between-read deletion cluster distance. Zero is the native choice for the deletion merge distance.\nExample: 20 sets a 20-base distance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merge_del_threshold",
            "short": "-md"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 0."
          }
        },
        {
          "id": "merge_ins_threshold",
          "label": "Within-read insertion merge distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--merge_ins_threshold"
          },
          "doc": "Purpose: Join nearby insertion signals on the same read before clustering across reads.\nValue: Integer distance in bases.\nIf omitted: The native parser uses 100.\nConditions: This applies to insertions on one read. The between-read insertion distance has its own setting.\nExample: 60 sets a 60-base distance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--merge_ins_threshold",
            "short": "-mi"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 100."
          }
        },
        {
          "id": "include_bed",
          "label": "Target intervals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "-include_bed",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select alignments overlapping the expanded target intervals for signature collection.\nValue: One tab-separated BED file with contig, 0-based start and exclusive end in its first three columns.\nIf omitted: The caller considers tasks across contigs in the alignment index.\nConditions: The release expands both ends by 1000 bases and tests read overlap. Breakpoints may fall outside the original interval. Supply plain data rows without a header and matching contig names.\nExample: nearby.bed has chrToy 2050–2070; the tested deletion at VCF position 1311 is retained.",
          "taffish:cli": {
            "origin": "local",
            "short": "-include_bed"
          },
          "taffish:nativeDefault": {
            "doc": "The caller considers tasks across contigs in the alignment index."
          }
        },
        {
          "id": "min_support",
          "label": "Minimum supporting reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--min_support"
          },
          "doc": "Purpose: Set the minimum distinct read support used by the variant clustering code.\nValue: Integer read count.\nIf omitted: The native parser uses 10.\nConditions: Read count is different from variant length or genotype quality. In this deletion fixture twelve reads support the call.\nExample: 12 preserves the synthetic deletion; 13 yields an empty callset.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_support",
            "short": "-s"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 10."
          }
        },
        {
          "id": "min_size",
          "label": "Minimum variant length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--min_size"
          },
          "doc": "Purpose: Exclude calls shorter than the selected structural-variant size.\nValue: Integer magnitude in bases, evaluated without the sign of SVLEN for an indel.\nIf omitted: The native parser uses 30.\nConditions: The 50-base deletion passes a minimum of 50 and is absent with a minimum of 51. Breakend records need separate interpretation.\nExample: 50 retains the 50-base deletion.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_size",
            "short": "-l"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 30."
          }
        },
        {
          "id": "max_size",
          "label": "Maximum variant length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max_size"
          },
          "doc": "Purpose: Apply an upper length limit to length-filtered variant classes.\nValue: Integer magnitude in bases, or -1 to disable the upper size bound.\nIf omitted: The native parser uses 100000.\nConditions: A 50-base deletion passes an upper limit of 50. Breakend records do not provide an ordinary signed indel length.\nExample: -1 removes the upper size limit.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_size",
            "short": "-L"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 100000."
          }
        },
        {
          "id": "min_siglength",
          "label": "Minimum CIGAR indel signal length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--min_siglength"
          },
          "doc": "Purpose: Set the minimum length of an individual insertion or deletion operation to extract as evidence.\nValue: Integer length in bases; the cutoff is inclusive.\nIf omitted: The native parser uses 10.\nConditions: Acts before final SV-size and read-support filtering.\nExample: 10 extracts CIGAR indel signals at least ten bases long.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_siglength",
            "short": "-sl"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 10."
          }
        },
        {
          "id": "genotype",
          "label": "Estimate sample genotypes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--genotype"
          },
          "doc": "Purpose: Compute sample genotype and quality fields for discovered variants. The sample column also exists when genotyping is off.\nValue: A switch taking no value.\nIf omitted: The VCF still has a sample column. In the tested deletion GT is ./., DV is populated and DR, PL and GQ are missing.\nConditions: For the tested deletion, enabling the flag filled GT, DR, DV, PL, GQ, QUAL and INFO/AF. This is discovery genotyping, separate from the disabled known-sites operation.\nExample: Enable --genotype to get GT 0/1 for the synthetic example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype"
          },
          "taffish:nativeDefault": {
            "doc": "The VCF still has a sample column. In the tested deletion GT is ./., DV is populated and DR, PL and GQ are missing."
          }
        },
        {
          "id": "gt_round",
          "label": "Genotyping alignment search limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--gt_round"
          },
          "doc": "Purpose: Set the iteration limit forwarded to the genotyping code. The breakend coverage search uses this bound.\nValue: Integer count of alignment iterations.\nIf omitted: The native parser uses 500.\nConditions: Relevant during genotyping. An identical deletion genotype at this setting is not evidence that the bound changes all variant classes.\nExample: 150 was exercised with --genotype.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gt_round"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 500."
          }
        },
        {
          "id": "read_range",
          "label": "Legacy read-range argument",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--read_range"
          },
          "doc": "Purpose: Supply the published read-range argument. The 2.1.4 parser accepts it, but the shipped caller has no code reading the parsed value.\nValue: Integer interval length, documented in bases.\nIf omitted: The native parser uses 1000.\nConditions: It has no observed effect on the deletion result. The parameter does not define target regions; use -include_bed for that purpose.\nExample: 81 produced the same data record as the single-worker baseline.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read_range"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 1000."
          }
        },
        {
          "id": "max_cluster_bias_INS",
          "label": "Insertion cluster distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--max_cluster_bias_INS"
          },
          "doc": "Purpose: Set how far apart insertion evidence may lie within a positional cluster.\nValue: Integer reference distance in bases.\nIf omitted: The native parser uses 100.\nConditions: Paired with the insertion length-difference ratio in the published platform examples.\nExample: 1000 is the published HiFi example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_cluster_bias_INS"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 100."
          }
        },
        {
          "id": "diff_ratio_merging_INS",
          "label": "Insertion length-difference ratio",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--diff_ratio_merging_INS"
          },
          "doc": "Purpose: Control the length separation used to split insertion alleles within a cluster.\nValue: Numeric multiplier of the mean candidate insertion length, expressed as a fraction.\nIf omitted: The native parser uses 0.3.\nConditions: The resolver compares adjacent sorted lengths, not sequence identity. The CLR and HiFi help examples use different ratios.\nExample: 0.9 is the published HiFi example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diff_ratio_merging_INS"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 0.3."
          }
        },
        {
          "id": "max_cluster_bias_DEL",
          "label": "Deletion cluster distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--max_cluster_bias_DEL"
          },
          "doc": "Purpose: Set the maximum positional distance used to cluster deletion evidence across reads.\nValue: Integer reference distance in bases.\nIf omitted: The native parser uses 200.\nConditions: This is the deletion clustering stage, separate from combining signals on a single read.\nExample: 200 is the published CLR example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_cluster_bias_DEL"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 200."
          }
        },
        {
          "id": "diff_ratio_merging_DEL",
          "label": "Deletion length-difference ratio",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--diff_ratio_merging_DEL"
          },
          "doc": "Purpose: Control the length separation used to split deletion alleles within a positional cluster.\nValue: Numeric multiplier of the mean deletion length, expressed as a fraction.\nIf omitted: The native parser uses 0.5.\nConditions: Larger adjacent length gaps separate alleles. The native code compares lengths, irrespective of the base-identity wording in the help.\nExample: 0.3 is the published nanopore example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diff_ratio_merging_DEL"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 0.5."
          }
        },
        {
          "id": "max_cluster_bias_INV",
          "label": "Inversion cluster distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--max_cluster_bias_INV"
          },
          "doc": "Purpose: Set the breakpoint distance used for grouping inversion signatures.\nValue: Integer reference distance in bases.\nIf omitted: The native parser uses 500.\nConditions: This targets inversion evidence. In the artificial split-read fixture the 700-base inversion remains supported by twelve reads at this setting.\nExample: 450 supplies a 450-base distance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_cluster_bias_INV"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 500."
          }
        },
        {
          "id": "max_cluster_bias_DUP",
          "label": "Duplication cluster distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--max_cluster_bias_DUP"
          },
          "doc": "Purpose: Set the breakpoint distance used for grouping duplication signatures.\nValue: Integer reference distance in bases.\nIf omitted: The native parser uses 500.\nConditions: This targets duplication evidence. The artificial same-contig split reads support a 100-base duplication at this setting.\nExample: 420 supplies a 420-base distance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_cluster_bias_DUP"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 500."
          }
        },
        {
          "id": "max_cluster_bias_TRA",
          "label": "Breakend cluster distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--max_cluster_bias_TRA"
          },
          "doc": "Purpose: Set the positional spacing used to group translocation or breakend signals.\nValue: Integer reference distance in bases.\nIf omitted: The native parser uses 50.\nConditions: The remote breakpoint and breakend orientation also participate in grouping. In the tested breakend, the partner locus appears in ALT and neither END nor SVLEN is present.\nExample: 55 supplies a 55-base distance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_cluster_bias_TRA"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 50."
          }
        },
        {
          "id": "diff_ratio_filtering_TRA",
          "label": "Breakend support fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--diff_ratio_filtering_TRA"
          },
          "doc": "Purpose: Set the fraction of cluster entries that the leading remote-breakpoint group or groups must account for.\nValue: Numeric support fraction.\nIf omitted: The native parser uses 0.6.\nConditions: The resolver compares group read support with cluster size. This is not a nucleotide-sequence identity measurement.\nExample: 0.65 supplies the support fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--diff_ratio_filtering_TRA"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 0.6."
          }
        },
        {
          "id": "remain_reads_ratio",
          "label": "Fraction for indel breakpoint estimation",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--remain_reads_ratio"
          },
          "doc": "Purpose: Choose how much of an indel allele group to use in the representative position and length estimates.\nValue: Numeric fraction of group evidence. The resolvers cap values above one and keep at least one observation.\nIf omitted: The native parser uses 1.0.\nConditions: This affects indel estimation after clustering. INFO/RE is the supporting-read count, not this fraction.\nExample: 0.8 uses a subset for the estimates.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remain_reads_ratio"
          },
          "taffish:nativeDefault": {
            "doc": "The native parser uses 1.0."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The release writes the VCF to the named output. Successful synthetic discovery runs leave capture.stdout empty. Read the named VCF after checking the process exit status.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "doc": "Read capture.stderr for contig processing, warnings, timing or error diagnostics. Check the process exit status alongside the VCF. On mismatched contig names the worker raised an error and left a header-only VCF and temporary files. A successful call with zero variants also has a header-only VCF.",
          "type": "File",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "variant_file",
          "type": "File",
          "label": "Discovery VCF",
          "doc": "The exact destination given in the output position.",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "scratch_files",
          "label": "Top-level binary intermediates and optional legacy tables in the isolated job directory.",
          "doc": "Top-level binary intermediates and optional legacy tables in the isolated job directory.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "DEL.pickle",
              "INS.pickle",
              "INV.pickle",
              "DUP.pickle",
              "TRA.pickle",
              "reads.pickle",
              "sigindex.pickle",
              "DEL.sigs",
              "INS.sigs",
              "INV.sigs",
              "DUP.sigs",
              "TRA.sigs",
              "reads.sigs"
            ]
          }
        },
        {
          "id": "scratch_folders",
          "label": "Retained per-contig and per-worker output directories in the isolated job directory.",
          "doc": "Retained per-contig and per-worker output directories in the isolated job directory.",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "outputBinding": {
            "glob": [
              "results",
              "signatures"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Both discovery forms read indexed files by name. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The release writes the VCF to the named output. Successful synthetic discovery runs leave capture.stdout empty. Read the named VCF after checking the process exit status."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read capture.stderr for contig processing, warnings, timing or error diagnostics. Check the process exit status alongside the VCF. On mismatched contig names the worker raised an error and left a header-only VCF and temporary files. A successful call with zero variants also has a header-only VCF."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "-Ivcf is parsed but disabled in 2.1.4; it raises an error before discovery. There is no working known-sites or regenotyping form."
        ],
        "missingOutputs": [
          "Scratch collection uses the documented filenames in the isolated job root. Read a different user-selected scratch directory directly. The VCF, stdout and stderr have explicit output ports."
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
          "evidence": "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md"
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
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "batches"
              },
              {
                "input": "sample"
              },
              {
                "input": "retain_work_dir"
              },
              {
                "input": "write_old_sigs"
              },
              {
                "input": "report_readid"
              },
              {
                "input": "ignore_sequence"
              },
              {
                "input": "max_split_parts"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_read_len"
              },
              {
                "input": "merge_del_threshold"
              },
              {
                "input": "merge_ins_threshold"
              },
              {
                "input": "include_bed"
              },
              {
                "input": "min_support"
              },
              {
                "input": "min_size"
              },
              {
                "input": "max_size"
              },
              {
                "input": "min_siglength"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gt_round"
              },
              {
                "input": "read_range"
              },
              {
                "input": "max_cluster_bias_INS"
              },
              {
                "input": "diff_ratio_merging_INS"
              },
              {
                "input": "max_cluster_bias_DEL"
              },
              {
                "input": "diff_ratio_merging_DEL"
              },
              {
                "input": "max_cluster_bias_INV"
              },
              {
                "input": "max_cluster_bias_DUP"
              },
              {
                "input": "max_cluster_bias_TRA"
              },
              {
                "input": "diff_ratio_filtering_TRA"
              },
              {
                "input": "remain_reads_ratio"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Use a positive worker count. Zero divides by zero before discovery.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "scratch-nonempty",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "work_dir"
                },
                "value": ""
              }
            },
            "doc": "The native program needs an existing nonempty scratch pathname.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ]
          },
          {
            "key": "output-nonempty",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "output"
                },
                "value": ""
              }
            },
            "doc": "Supply a nonempty destination filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "bam",
            "label": "Discover variants in a sorted BAM",
            "doc": "Use the indexed long-read alignment, matching FASTA, a new VCF name and a dedicated existing scratch directory. Read calls from the VCF and progress from stderr. The baseline produces one 50-base deletion with support from twelve reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the indexed long-read alignment, matching FASTA, a new VCF name and a dedicated existing scratch directory. Read calls from the VCF and progress from stderr. The baseline produces one 50-base deletion with support from twelve reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "one-thread",
                "doc": "Run the one thread comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/default/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/one-thread/outputs.json"
            ]
          },
          {
            "key": "cram",
            "label": "Discover variants in a reference-matched CRAM",
            "doc": "Supply the CRAM with its CRAI and its exact reference FASTA/FAI. The artificial CRAM and BAM yielded the same deletion, position and support. A CRAM with an absent index failed before producing a VCF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the CRAM with its CRAI and its exact reference FASTA/FAI. The artificial CRAM and BAM yielded the same deletion, position and support. A CRAM with an absent index failed before producing a VCF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/cram/outputs.json"
            ]
          },
          {
            "key": "genotype",
            "label": "Report sample genotypes for discovered calls",
            "doc": "Enable genotyping for this discovery run. Use the sample column in the output VCF for GT, DR, DV, PL and GQ. INFO/AF in the test is 12/(12+5) = 0.7059 and GT is 0/1. Without the flag the same deletion has GT ./., DV 12 and no INFO/AF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "sample"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gt_round"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "genotype"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable genotyping for this discovery run. Use the sample column in the output VCF for GT, DR, DV, PL and GQ. INFO/AF in the test is 12/(12+5) = 0.7059 and GT is 0/1. Without the flag the same deletion has GT ./., DV 12 and no INFO/AF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "ToyDiploid"
                  },
                  {
                    "ref": {
                      "input": "genotype"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gt_round"
                    },
                    "value": 150
                  }
                ]
              },
              {
                "key": "cram-genotype",
                "doc": "Run the cram genotype comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "ToyDiploid"
                  },
                  {
                    "ref": {
                      "input": "genotype"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-genotype",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "genotype"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/genotype/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/cram-genotype/outputs.json"
            ]
          },
          {
            "key": "targets",
            "label": "Collect evidence near target intervals",
            "doc": "Provide a three-column BED file. Reads overlapping intervals expanded by 1000 bases can contribute evidence; there is no final filter against the original BED coordinates. Check the VCF positions if exact membership is needed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "include_bed"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "include_bed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a three-column BED file. Reads overlapping intervals expanded by 1000 bases can contribute evidence; there is no final filter against the original BED coordinates. Check the VCF positions if exact membership is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "include_bed"
                    },
                    "value": {
                      "class": "File",
                      "location": "within.bed"
                    }
                  }
                ]
              },
              {
                "key": "nearby-bed",
                "doc": "Run the nearby bed comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "include_bed"
                    },
                    "value": {
                      "class": "File",
                      "location": "nearby.bed"
                    }
                  }
                ]
              },
              {
                "key": "distant-bed",
                "doc": "Run the distant bed comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "include_bed"
                    },
                    "value": {
                      "class": "File",
                      "location": "distant.bed"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-targets",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "include_bed"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/within-bed/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/nearby-bed/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/distant-bed/outputs.json"
            ]
          },
          {
            "key": "classes",
            "label": "Read all five structural-variant classes",
            "doc": "The artificial BAM yields an insertion at 1580, deletion at 3305, duplication at 5606, inversion at 8506 and inter-contig breakend at 12105 on toyA. The breakend ALT A[toyB:4006[ records the partner and orientation. There are twelve supporting reads per class. Setting the maximum number of split parts to one removes the three split-read classes in this fixture; the CIGAR insertion and deletion remain.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "genotype"
              },
              {
                "input": "report_readid"
              },
              {
                "input": "ignore_sequence"
              },
              {
                "input": "max_split_parts"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The artificial BAM yields an insertion at 1580, deletion at 3305, duplication at 5606, inversion at 8506 and inter-contig breakend at 12105 on toyA. The breakend ALT A[toyB:4006[ records the partner and orientation. There are twelve supporting reads per class. Setting the maximum number of split parts to one removes the three split-read classes in this fixture; the CIGAR insertion and deletion remain.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "class-reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "class-explicit",
                "doc": "Run the class explicit comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "class-reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "genotype"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "report_readid"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ignore_sequence"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "class-single-segment",
                "doc": "Run the class single segment comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "class-reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_split_parts"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "class-no-split-limit",
                "doc": "Run the class no split limit comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "class-reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_split_parts"
                    },
                    "value": -1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/classes-01/data/all/calls.vcf",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/classes-01/data/explicit/calls.vcf",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/classes-01/data/single-segment/calls.vcf",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/classes-01/data/no-split-limit/calls.vcf"
            ]
          },
          {
            "key": "support",
            "label": "Filter on read support and query length",
            "doc": "Set minimum support, mapping quality or read length to control the evidence used. A header-only VCF is a successful result when no call qualifies. Compare the equality and just-over-threshold examples.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_support"
              },
              {
                "input": "min_read_len"
              },
              {
                "input": "min_mapq"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set minimum support, mapping quality or read length to control the evidence used. A header-only VCF is a successful result when no call qualifies. Compare the equality and just-over-threshold examples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_support"
                    },
                    "value": 12
                  }
                ]
              },
              {
                "key": "support-over",
                "doc": "Run the support over comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_support"
                    },
                    "value": 13
                  }
                ]
              },
              {
                "key": "read-length-equal",
                "doc": "Run the read length equal comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_read_len"
                    },
                    "value": 600
                  }
                ]
              },
              {
                "key": "read-length-over",
                "doc": "Run the read length over comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_read_len"
                    },
                    "value": 601
                  }
                ]
              },
              {
                "key": "quality",
                "doc": "Run the quality comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 61
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/support-boundary/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/support-over/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/read-length-equal/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/read-length-over/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/quality/outputs.json"
            ]
          },
          {
            "key": "size",
            "label": "Set indel size bounds",
            "doc": "Select variants by size magnitude. The artificial deletion has SVLEN -50 and passes both length bounds when set to 50. A minimum of 51 excludes it.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_size"
              },
              {
                "input": "max_size"
              },
              {
                "input": "max_split_parts"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select variants by size magnitude. The artificial deletion has SVLEN -50 and passes both length bounds when set to 50. A minimum of 51 excludes it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "max_size"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "limit-over",
                "doc": "Run the limit over comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 51
                  }
                ]
              },
              {
                "key": "unbounded",
                "doc": "Run the unbounded comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_size"
                    },
                    "value": -1
                  },
                  {
                    "ref": {
                      "input": "max_split_parts"
                    },
                    "value": -1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/limit-equal/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/limit-over/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/unbounded/outputs.json"
            ]
          },
          {
            "key": "collect",
            "label": "Adjust signature extraction",
            "doc": "Select chunk size, single-read signal merge distances and the minimum CIGAR signal length. Inspect the output VCF. Tuning these settings does not itself produce a signature table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "batches"
              },
              {
                "input": "merge_del_threshold"
              },
              {
                "input": "merge_ins_threshold"
              },
              {
                "input": "min_siglength"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select chunk size, single-read signal merge distances and the minimum CIGAR signal length. Inspect the output VCF. Tuning these settings does not itself produce a signature table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batches"
                    },
                    "value": 4000
                  },
                  {
                    "ref": {
                      "input": "merge_del_threshold"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "merge_ins_threshold"
                    },
                    "value": 60
                  },
                  {
                    "ref": {
                      "input": "min_siglength"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/collection/outputs.json"
            ]
          },
          {
            "key": "read-names",
            "label": "List the supporting read identifiers",
            "doc": "Enable read IDs, then inspect INFO/RNAMES in each VCF record. The deletion has twelve identifiers; the five reference-supporting reads are outside this list.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "report_readid"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "report_readid"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable read IDs, then inspect INFO/RNAMES in each VCF record. The deletion has twelve identifiers; the five reference-supporting reads are outside this list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "report_readid"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-names",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "report_readid"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "names"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/read-names/outputs.json"
            ]
          },
          {
            "key": "symbolic",
            "label": "Write symbolic indel alleles",
            "doc": "Write N for REF and <DEL> or <INS> for ALT on indel calls. The deletion in the toy data retains its position, length and support. Genotyping is an independent choice.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "ignore_sequence"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "ignore_sequence"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write N for REF and <DEL> or <INS> for ALT on indel calls. The deletion in the toy data retains its position, length and support. Genotyping is an independent choice.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ignore_sequence"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-symbolic",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "ignore_sequence"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/symbolic/outputs.json"
            ]
          },
          {
            "key": "retain",
            "label": "Keep intermediates for inspection",
            "doc": "Retain the dedicated working directory. Look for per-type .pickle files, a signature index, signatures/ and results/. Start a fresh directory for a new call.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "retain_work_dir"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "retain_work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retain the dedicated working directory. Look for per-type .pickle files, a signature index, signatures/ and results/. Start a fresh directory for a new call.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "retain_work_dir"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-retain",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "retain_work_dir"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/retain/outputs.json"
            ]
          },
          {
            "key": "legacy",
            "label": "Export legacy signature tables",
            "doc": "Enable legacy tables and retain the scratch data. Read DEL.sigs and the other type-specific files there, independently of the final VCF. Without retention the legacy tables are removed on normal cleanup.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "retain_work_dir"
              },
              {
                "input": "write_old_sigs"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "retain_work_dir"
              },
              {
                "input": "write_old_sigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable legacy tables and retain the scratch data. Read DEL.sigs and the other type-specific files there, independently of the final VCF. Without retention the legacy tables are removed on normal cleanup.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "retain_work_dir"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "write_old_sigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "retain_work_dir"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "write_old_sigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants",
              "scratch",
              "tables"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/legacy/outputs.json"
            ]
          },
          {
            "key": "platform",
            "label": "Apply the published platform-specific indel settings",
            "doc": "Choose the published CLR, HiFi or nanopore group of four clustering values. These are explicit values in the release help. They are not a preset flag or an accuracy benchmark.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "max_cluster_bias_INS"
              },
              {
                "input": "diff_ratio_merging_INS"
              },
              {
                "input": "max_cluster_bias_DEL"
              },
              {
                "input": "diff_ratio_merging_DEL"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "max_cluster_bias_INS"
              },
              {
                "input": "diff_ratio_merging_INS"
              },
              {
                "input": "max_cluster_bias_DEL"
              },
              {
                "input": "diff_ratio_merging_DEL"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the published CLR, HiFi or nanopore group of four clustering values. These are explicit values in the release help. They are not a preset flag or an accuracy benchmark.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_INS"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_INS"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_DEL"
                    },
                    "value": 200
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_DEL"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "hifi",
                "doc": "Run the hifi comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_INS"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_INS"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_DEL"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_DEL"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "ont",
                "doc": "Run the ont comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_INS"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_INS"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_DEL"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_merging_DEL"
                    },
                    "value": 0.3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-platform",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_cluster_bias_INS"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "diff_ratio_merging_INS"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_cluster_bias_DEL"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "diff_ratio_merging_DEL"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/clr/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/hifi/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/ont/outputs.json"
            ]
          },
          {
            "key": "breakpoints",
            "label": "Adjust breakpoint clustering and estimation",
            "doc": "Choose distances for inversion, duplication and translocation clusters, the remote-cluster support fraction, or the indel evidence fraction for estimating position and length. The five-class fixture reports a 100-base duplication and a 700-base inversion. The breakend partner is encoded in ALT; the indel length-ratio controls are separate from the breakend support fraction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "max_cluster_bias_INV"
              },
              {
                "input": "max_cluster_bias_DUP"
              },
              {
                "input": "max_cluster_bias_TRA"
              },
              {
                "input": "diff_ratio_filtering_TRA"
              },
              {
                "input": "remain_reads_ratio"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose distances for inversion, duplication and translocation clusters, the remote-cluster support fraction, or the indel evidence fraction for estimating position and length. The five-class fixture reports a 100-base duplication and a 700-base inversion. The breakend partner is encoded in ALT; the indel length-ratio controls are separate from the breakend support fraction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "class-reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_INV"
                    },
                    "value": 450
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_DUP"
                    },
                    "value": 420
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_TRA"
                    },
                    "value": 55
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_filtering_TRA"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "remain_reads_ratio"
                    },
                    "value": 0.8
                  }
                ]
              },
              {
                "key": "breakpoint-options",
                "doc": "Run the breakpoint options comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_INV"
                    },
                    "value": 450
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_DUP"
                    },
                    "value": 420
                  },
                  {
                    "ref": {
                      "input": "max_cluster_bias_TRA"
                    },
                    "value": 55
                  },
                  {
                    "ref": {
                      "input": "diff_ratio_filtering_TRA"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "remain_reads_ratio"
                    },
                    "value": 0.8
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/classes-01/data/supported-options/calls.vcf",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/breakpoint-options/outputs.json"
            ]
          },
          {
            "key": "legacy-range",
            "label": "Reproduce a run specifying the legacy read-range option",
            "doc": "The release parser accepts this value; no discovery code reads it. Compare the data row from the single-worker example to the run with 81. They match including position, counts and genotype placeholders.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "read_range"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "read_range"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The release parser accepts this value; no discovery code reads it. Compare the data row from the single-worker example to the run with 81. They match including position, counts and genotype placeholders.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "alignments.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "read_range"
                    },
                    "value": 81
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-legacy-range",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "read_range"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/unused-range/outputs.json"
            ]
          },
          {
            "key": "small",
            "label": "Interpret a header-only VCF on a small fixture",
            "doc": "The package fixture has four 200-base supporting reads. Native defaults produce a VCF header and no records. The package smoke thresholds report one 50-base deletion supported by four reads. Inspect VCF data rows rather than the file size.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_support"
              },
              {
                "input": "min_read_len"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_size"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The package fixture has four 200-base supporting reads. Native defaults produce a VCF header and no records. The package smoke thresholds report one 50-base deletion supported by four reads. Inspect VCF data rows rather than the file size.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  }
                ]
              },
              {
                "key": "packaged-smoke",
                "doc": "Run the packaged smoke comparison and inspect the variant records and named outputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_support"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_read_len"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "taf_smoke"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/packaged-default/outputs.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/native-01/data/runs/packaged-smoke/outputs.json"
            ]
          },
          {
            "key": "workers",
            "label": "Run a small alignment with several workers",
            "doc": "Set four workers on the one-contig packaged fixture and read the output VCF. With the same thresholds, one and four workers report the same deletion at chr1 position 207 with four supporting reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "min_support"
              },
              {
                "input": "min_read_len"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_size"
              },
              {
                "input": "sample"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set four workers on the one-contig packaged fixture and read the output VCF. With the same thresholds, one and four workers report the same deletion at chr1 position 207 with four supporting reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "min_support"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_read_len"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "min_size"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "sample"
                    },
                    "value": "taf_smoke"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-workers",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
                  "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/data/four-workers/calls.vcf"
            ]
          },
          {
            "key": "split-insertion",
            "label": "Read an insertion supported by two alignment segments",
            "doc": "The toy split reads have a 60-base reference overlap and an 80-base gap on each read. The VCF reports a 140-base insertion at toySplit position 1270. The alternate allele consists of its anchor base followed by 140 query bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The toy split reads have a 60-base reference overlap and an 80-base gap on each read. The VCF reports a 140-base insertion at toySplit position 1270. The alternate allele consists of its anchor base followed by 140 query bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "split.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "split-ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/data/split-insertion/calls.vcf"
            ]
          },
          {
            "key": "ambiguous-reference",
            "label": "Interpret alleles at an ambiguous reference base",
            "doc": "Inspect REF and ALT separately. On the artificial reference the deletion REF begins ACCAGACAAA, corresponding to the ten ambiguity letters at that position. Its ALT retains the original anchor R. The breakend also retains R in ALT. This describes the emitted VCF fields.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "reference"
              },
              {
                "input": "output"
              },
              {
                "input": "work_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect REF and ALT separately. On the artificial reference the deletion REF begins ACCAGACAAA, corresponding to the ten ambiguity letters at that position. Its ALT retains the original anchor R. The breakend also retains R in ALT. This describes the emitted VCF fields.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "classes.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ambiguity.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "calls.vcf"
                  },
                  {
                    "ref": {
                      "input": "work_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "variants"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/data/ambiguous-bases/calls.vcf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The release writes the VCF to the named output. Successful synthetic discovery runs leave capture.stdout empty. Read the named VCF after checking the process exit status.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read capture.stderr for contig processing, warnings, timing or error diagnostics. Check the process exit status alongside the VCF. On mismatched contig names the worker raised an error and left a header-only VCF and temporary files. A successful call with zero variants also has a header-only VCF.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ]
          },
          {
            "key": "variants",
            "label": "Variant calls",
            "doc": "Read the named plain-text VCF 4.2. Inspect data lines after #CHROM. A header-only result contains no calls. INFO/SVTYPE identifies the class. For indels SVLEN is signed and INFO/RE counts supporting reads. The PRECISE INFO flag can appear even when the sample genotype is missing. For a breakend, read the partner locus and orientation from ALT. In the five-class example, toyA position 12105 has REF A and ALT A[toyB:4006[. The BND row omits INFO/END and INFO/SVLEN. With upper-case ambiguity codes in the reference, this release normalizes REF and can keep the original anchor in ALT. Compare the alignment and reference names before interpreting an empty callset.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ]
          },
          {
            "key": "genotypes",
            "label": "Per-sample genotype and evidence",
            "doc": "Read FORMAT GT:DR:DV:PL:GQ in the named VCF. DR counts reference support and DV alternate support. The genotyped deletion reports QUAL 72.5, GT 0/1, DR 5, DV 12 and INFO/AF 0.7059 on this toy fixture.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "genotype"
              },
              "value": true
            }
          },
          {
            "key": "names",
            "label": "Names of supporting reads",
            "doc": "Read INFO/RNAMES in each VCF call when read-ID reporting is enabled.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "report_readid"
              },
              "value": true
            }
          },
          {
            "key": "scratch",
            "label": "Retained native intermediates",
            "doc": "Inspect the per-type .pickle files, sigindex.pickle, signatures/ and results/ in the scratch directory. Their number varies with contigs and workers. Normal cleanup removes these products.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "retain_work_dir"
              },
              "value": true
            }
          },
          {
            "key": "tables",
            "label": "Legacy signature tables",
            "doc": "Inspect DEL.sigs, INS.sigs, DUP.sigs, INV.sigs, TRA.sigs and reads.sigs within retained scratch space. Files can be empty when a type has no support.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/source/src/cuteSV/cuteSV",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/upstream-01/parser.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/class-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-products-01/result.json",
              "../../../../../../logs/bio/tools/cutesv/2.1.4-r1/rev-1/version-cases-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "retain_work_dir"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "write_old_sigs"
                  },
                  "value": true
                }
              ]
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
