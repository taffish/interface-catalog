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
  "taffish:entryBasis": "The fixed package exposes three host queries and one owned native executable, clustalo. The finite-stdin form is an adapter of that same binary. The tagged launcher, Debian 1.2.4-7 files and the fixed linux/arm64 release were checked.",
  "taffish:app": {
    "repository": "https://github.com/taffish/clustal-omega",
    "name": "clustal-omega",
    "version": "1.2.4-r1",
    "command": "taf-clustal-omega"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Clustal Omega task",
      "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here.",
      "baseCommand": [
        "taf-clustal-omega",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here.",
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
          "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr if the host reports a packaging or compile error."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#clustalo",
            "#stdin",
            "#package-version",
            "#package-compile"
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
            "label": "Choose a Clustal Omega task",
            "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here.",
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
                "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here.",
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
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-help0/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaged help. Use clustalo for native alignments or its own help and version. Choose the finite-stream form for a pipe. No input sequences are read here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-help0/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr if the host reports a packaging or compile error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-help0/stdout"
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
      "label": "Read the TAFFISH package version",
      "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number.",
      "baseCommand": [
        "taf-clustal-omega",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number.",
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
          "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr if the host reports a packaging or compile error."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md"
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
            "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number.",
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
                "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number.",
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
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-version0/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Report the package name, repository and complete wrapper version 1.2.4-r1. The host also accepts -v. Native clustalo --version reports the upstream number.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-version0/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr if the host reports a packaging or compile error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/host-version0/stdout"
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
      "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment.",
      "baseCommand": [
        "taf-clustal-omega",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment.",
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
          "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr if the host reports a packaging or compile error."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Custom compiler arguments are available through the host terminal. The bound form prints the default."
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
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md"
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
            "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment.",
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
                "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment.",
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
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/docker-compile-bare/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the shell code for the default packaged command. At a terminal append clustalo and its options to --compile to see a specific invocation. The preview does not run an alignment.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/docker-compile-bare/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr if the host reports a packaging or compile error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/host-01/docker-compile-bare/stdout"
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
      "id": "#clustalo",
      "class": "CommandLineTool",
      "label": "Clustal Omega multiple sequence alignment",
      "doc": "Align protein, DNA or RNA records, combine fixed profiles, read or save distance matrices and guide trees, or query this specific build. Start with at least two labeled records for ordinary input. Use the profile routes when original group columns must stay fixed. One first profile alone can exit successfully without emitting an alignment.",
      "baseCommand": [
        "taf-clustal-omega",
        "clustalo"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Show upstream help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the option inventory of the installed clustalo binary.\nValue: A switch with no argument.\nIf omitted: Continue with the requested analysis or query.\nConditions: After clustalo, help takes precedence over both version queries and analysis checks. The host's own --help selects the package guide.\nExample: Enable --help for the native inventory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Show upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the short upstream version.\nValue: A switch with no argument.\nIf omitted: Clustalo does not print this version query.\nConditions: Place the flag after clustalo. In the absence of --help the short query precedes --long-version and analysis checks. The host's version includes -r1.\nExample: Enable --version to read 1.2.4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "long_version",
          "label": "Show build identity",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--long-version"
          },
          "doc": "Purpose: Print the upstream version, code name and the binary build date.\nValue: A switch with no argument.\nIf omitted: No build metadata is requested.\nConditions: This query precedes analysis checks. Native --help or --version takes precedence when also supplied. The Debian package revision is recorded separately.\nExample: Enable --long-version to read the AndreaGiacomo build line.",
          "taffish:cli": {
            "origin": "local",
            "long": "--long-version"
          }
        },
        {
          "id": "input_file",
          "label": "Input sequences or alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--infile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the ordinary sequence set for an alignment. Use the finite-stream entry for native -i -.\nValue: One readable sequence file, for example FASTA. Aliases are -i and --in.\nIf omitted: Two pre-aligned profile files can be used in its place. Queries need no sequence input.\nConditions: An ordinary file needs at least two named rows. Aligned input may supply an alignment-derived background and is realigned. Preserve profile columns with profile inputs.\nExample: Supply proteins.fa for the five artificial protein records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infile",
            "short": "-i"
          }
        },
        {
          "id": "profile1",
          "label": "First fixed profile",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--profile1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Preserve the existing alignment columns of a group while combining it with another group.\nValue: One aligned sequence file. --p1 is an alias.\nIf omitted: Ordinary input is aligned without a separately supplied first group.\nConditions: Give either a second profile or ordinary sequences to add. A first profile alone can exit zero and leave no result.\nExample: Choose left.fa together with right.fa or an ordinary input file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--profile1"
          }
        },
        {
          "id": "profile2",
          "label": "Second fixed profile",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--profile2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the second group for a profile-to-profile alignment.\nValue: One aligned sequence file. --p2 is an alias.\nIf omitted: Use an ordinary input to add sequences to the first profile, or align ordinary sequences alone.\nConditions: Requires a first profile. The two-profile route excludes an ordinary input file. Input identifiers should distinguish the groups.\nExample: Choose right.fa when left.fa is the first profile.",
          "taffish:cli": {
            "origin": "local",
            "long": "--profile2"
          }
        },
        {
          "id": "is_profile",
          "label": "Treat ungapped input as aligned",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--is-profile"
          },
          "doc": "Purpose: Override the ordinary recognition that an equal-width ungapped profile does not look pre-aligned.\nValue: A switch with no argument.\nIf omitted: Clustalo examines whether a supplied profile appears aligned and can reject a gapless group.\nConditions: Use a genuinely aligned set or a single sequence serving as a profile. This flag does not make ragged rows a curated alignment.\nExample: Enable --is-profile for the gapless equal-width flat.fa profile.",
          "taffish:cli": {
            "origin": "local",
            "long": "--is-profile"
          }
        },
        {
          "id": "hmm",
          "label": "Background profile HMM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--hmm-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide a precomputed background model to guide protein alignment.\nValue: One HMMER2 or HMMER3 model file readable by clustalo. The bound form supplies one file.\nIf omitted: Ordinary protein inputs start without a supplied external model.\nConditions: The release accepts repeated --hmm-in, reads the named files and warns that only the first global model is used. Model construction is outside this command.\nExample: Select the artificial uniform.hmm model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm-in"
          }
        },
        {
          "id": "batch",
          "label": "Per-sequence background assignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--hmm-batch",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate input sequence names with existing background model files.\nValue: A text file with the exact sequence identifier first and zero or more whitespace-separated model paths on that line.\nIf omitted: There are no per-sequence background assignments.\nConditions: Every embedded model path must be visible to the running program. Relative paths resolve from its work directory. Missing models and unrecognized labels can warn and still produce a result. This file's staging does not stage its embedded paths.\nExample: Provide batch.txt and make its referenced uniform.hmm available at the recorded job-visible path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm-batch"
          }
        },
        {
          "id": "dealign",
          "label": "Discard existing sequence alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--dealign"
          },
          "doc": "Purpose: Remove input gap information before starting an ordinary sequence alignment.\nValue: A switch with no argument.\nIf omitted: Clustalo recognizes already aligned input and uses the corresponding alignment-based procedure.\nConditions: For the aligned toy input this changes the initial rowA/rowB distance from 0.125 to 0.5. It is distinct from preserving columns of fixed profiles.\nExample: Enable --dealign for aligned.fa to start from ungapped rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dealign"
          }
        },
        {
          "id": "seqtype",
          "label": "Sequence alphabet",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "Protein",
                "RNA",
                "DNA"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--seqtype"
          },
          "doc": "Purpose: Select the input alphabet explicitly.\nValue: Protein for amino acids, RNA for RNA letters or DNA for DNA letters. -t is the short spelling.\nIf omitted: The reader infers the sequence type.\nConditions: Choose the alphabet of the provided records. A filename extension alone does not determine the type.\nExample: Choose RNA when supplying rna.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seqtype",
            "short": "-t"
          }
        },
        {
          "id": "input_format",
          "label": "Input encoding",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--infmt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a reader explicitly when the input encoding is known.\nValue: The advertised spellings are a2m, fa, fasta, clu, clustal, msf, phy, phylip, selex, st, stockholm, vie or vienna. FASTA/A2M is header based, CLUSTAL block based, MSF weighted, PHYLIP fixed-name, SELEX/Stockholm alignment tables and Vienna unwrapped FASTA.\nIf omitted: Clustalo detects the input encoding from the file.\nConditions: Native MSF output has invalid negative weights for this reader. Positive-weight MSF reads successfully. The Vienna writer's output reads with fasta or autodetection; explicit vie/vienna reported zero sequences.\nExample: Choose msf for the positive-weight weighted.msf fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infmt"
          }
        },
        {
          "id": "matrix_in",
          "label": "Previously computed distances",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--distmat-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read labeled pairwise distances in place of computing distances from the sequences.\nValue: One clustalo distance file with the row count, sequence labels and one value per column.\nIf omitted: Compute distances internally for guide-tree construction.\nConditions: Use distances, matching sequence labels/order and the corresponding input sequences. Do not provide a guide tree as well. Rounded text can change the last digits of a recomputed tree.\nExample: Use pairs.dist saved by the full-distance example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distmat-in"
          }
        },
        {
          "id": "matrix_out",
          "label": "Distance or identity matrix path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--distmat-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the labeled pairwise comparison matrix where the active route computes it.\nValue: A new job-relative filename. The first line is the number of rows.\nIf omitted: The distance matrix is used internally and no file is requested.\nConditions: Use --full, or a positive iteration count with --full-iter and at least one guide iteration. A supplied guide tree excludes matrix output. Two sequences and bypassed routes can skip the file.\nExample: Use pairs.dist and enable --full.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distmat-out"
          }
        },
        {
          "id": "tree_in",
          "label": "Previously computed guide tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--guidetree-in",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Reuse a guide tree to direct progressive alignment and skip its initial construction.\nValue: One Newick guide tree whose leaf names identify the input sequences.\nIf omitted: Construct the initial guide tree from pairwise distances.\nConditions: Exclude distance input and matrix output. Requesting both an input and an output guide tree requires iteration.\nExample: Use guide.dnd saved for the five-row protein input.",
          "taffish:cli": {
            "origin": "local",
            "long": "--guidetree-in"
          }
        },
        {
          "id": "tree_out",
          "label": "Guide tree output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--guidetree-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the guide tree used for progressive alignment when the chosen route constructs one.\nValue: A new relative path for a Newick tree with sequence labels and branch lengths.\nIf omitted: The guide tree is used internally.\nConditions: With only two sequences the tested route omitted the tree. A clustering guide does not establish an evolutionary history.\nExample: Use guide.dnd with the five-row protein fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--guidetree-out"
          }
        },
        {
          "id": "pileup",
          "label": "Align sequentially",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--pileup"
          },
          "doc": "Purpose: Use sequential alignment in input order.\nValue: A switch with no argument.\nIf omitted: Use the normal guide-tree based alignment procedure.\nConditions: A pile-up on ordinary input returned the main alignment and skipped requested matrix, tree, posterior and cluster outputs. Iteration with pile-up produces a warning.\nExample: Enable --pileup with proteins.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pileup"
          }
        },
        {
          "id": "full",
          "label": "Full initial distance calculation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--full"
          },
          "doc": "Purpose: Request all pairwise distances for the initial guide tree.\nValue: A switch with no argument.\nIf omitted: The normal initial setting is mBed. A small ordinary input may turn it off after option validation.\nConditions: Required for an initial complete distance file. Full calculations can cost more time and memory as the number of rows grows.\nExample: Enable --full when writing pairs.dist.",
          "taffish:cli": {
            "origin": "local",
            "long": "--full"
          }
        },
        {
          "id": "full_iter",
          "label": "Full distances during iteration",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--full-iter"
          },
          "doc": "Purpose: Use complete pairwise distances when rebuilding the guide tree during refinement.\nValue: A switch with no argument.\nIf omitted: The iteration setting uses mBed unless adjusted.\nConditions: Choose a positive iteration count and allow at least one guide-tree iteration for an iterated matrix without --full.\nExample: Enable --full-iter with one iteration.",
          "taffish:cli": {
            "origin": "local",
            "long": "--full-iter"
          }
        },
        {
          "id": "cluster_size",
          "label": "Soft subcluster size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--cluster-size"
          },
          "doc": "Purpose: Change the soft upper target for mBed subclusters.\nValue: A positive integer in sequences per subcluster; this implementation leaves its initialized size for a nonpositive value.\nIf omitted: The initialized soft maximum is 100 sequences.\nConditions: Small inputs at or below the active size may use full distances automatically. Size is not a guarantee of the number of clusters.\nExample: Use 2 on the five-row fixture to produce four clusters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cluster-size"
          }
        },
        {
          "id": "cluster_out",
          "label": "Subcluster membership file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--clustering-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write mBed memberships, source row indices and branch labels.\nValue: A job-relative text filename.\nIf omitted: No cluster membership output file is requested.\nConditions: An inactive clustering route can leave this path absent or leave an old file untouched. An active route writes over an existing file even without --force.\nExample: Use group.txt with cluster size 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--clustering-out"
          }
        },
        {
          "id": "trans",
          "label": "Transitivity setting",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--trans"
          },
          "doc": "Purpose: Pass the integer transitivity option exposed in the help synopsis.\nValue: An integer passed to the native transitivity setting.\nIf omitted: The release initializes it to 0.\nConditions: The tagged Debian sources store the value. Values 0 and 1 gave the same tested MSA, distances and tree; no changed result or additional iteration is promised.\nExample: Use 1 for comparison with the unmodified full-distance run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trans"
          }
        },
        {
          "id": "posterior",
          "label": "Per-sequence posterior summary",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 23,
            "prefix": "--posterior-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one row per sequence after the final alignment is available.\nValue: A job-relative text filename. Columns include record index, identifier, L1, L2, sum, sum/L1 and HH score.\nIf omitted: No posterior report is requested.\nConditions: L1 counts the stored input string, including retained original gaps. L2 is the hit template length. This file can overwrite an existing path without --force. Pile-up or a direct profile merge may skip it.\nExample: Choose site.post and confirm the five identifiers against the original FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--posterior-out"
          }
        },
        {
          "id": "kimura",
          "label": "Correct aligned distances",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--use-kimura"
          },
          "doc": "Purpose: Apply the Kimura correction to initial distance comparisons on aligned rows.\nValue: A switch with no argument.\nIf omitted: Use uncorrected distances.\nConditions: Exclude --percent-id. On the short unaligned protein fixture this flag did not change the initial k-tuple distances. The input must suit the correction.\nExample: Enable --use-kimura with aligned.fa, --full and a matrix filename.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-kimura"
          }
        },
        {
          "id": "percent",
          "label": "Express matrix values as percentages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--percent-id"
          },
          "doc": "Purpose: Report 100 times one minus the distance in the saved matrix.\nValue: A switch with no argument.\nIf omitted: Write distances, with zero diagonal.\nConditions: Exclude --use-kimura. For aligned input the identity denominator is the shorter ungapped length. On unaligned input these values derive from k-tuple distances and can differ from the final MSA's pairwise identity.\nExample: Enable --percent-id with aligned.fa and inspect 87.5 for rowA versus rowB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--percent-id"
          }
        },
        {
          "id": "output",
          "label": "Alignment output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the computed MSA to a named file.\nValue: A relative filename. -o and --out are aliases.\nIf omitted: The main alignment goes to stdout for a regular alignment.\nConditions: The native value - creates a file literally named -. Use omission for stdout. Existing files require --force. In tree-only, direct single-profile and other skipped-output cases a zero exit can leave the file absent.\nExample: Use out.fa for the main MSA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile",
            "short": "-o"
          }
        },
        {
          "id": "output_format",
          "label": "Alignment output format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--outfmt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how aligned names, letters and gaps are serialized.\nValue: Use a2m, fa, fasta, clu, clustal, msf, phy, phylip, selex, st, stockholm, vie or vienna. FASTA/A2M uses headers, CLUSTAL writes blocks, MSF adds a weight table, PHYLIP fixed-width labels, Stockholm/SELEX tables and Vienna unwrapped FASTA.\nIf omitted: The writer uses FASTA.\nConditions: PHYLIP can truncate different names to the same 10 characters. MSF from this release has negative weights that its own reader rejects. Check actual file contents independently of the extension.\nExample: Choose stockholm to write a Stockholm table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfmt"
          }
        },
        {
          "id": "resno",
          "label": "Annotate CLUSTAL blocks with residue counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--residuenumber"
          },
          "doc": "Purpose: Add each row's cumulative count of non-gap residues to CLUSTAL output.\nValue: A switch with no argument. --resno is an alias.\nIf omitted: Omit these end-of-block counts.\nConditions: Use a CLUSTAL output format. Gapped and ungapped rows can have different counts in the same block.\nExample: Enable --residuenumber with clu and a wrap width of 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--residuenumber"
          }
        },
        {
          "id": "wrap",
          "label": "Residues per output line",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--wrap"
          },
          "doc": "Purpose: Set the line width for writers that support wrapping.\nValue: An integer in residues per line, normally positive.\nIf omitted: The release initializes the width to 60.\nConditions: Handling depends on the writer. Vienna intentionally writes an unwrapped sequence line.\nExample: Use 7 in a CLUSTAL alignment to compare two blocks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--wrap"
          }
        },
        {
          "id": "order",
          "label": "Sequence order in the result",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "input-order",
                "tree-order"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--output-order"
          },
          "doc": "Purpose: Choose the order in which the MSA presents its records.\nValue: input-order keeps input order. tree-order follows the guide-tree leaf order.\nIf omitted: The default is input-order.\nConditions: Rows can change position while retaining their sequence identifiers. Use identifiers when comparing aligned residues.\nExample: Choose tree-order to put indigo first on the five-row fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-order"
          }
        },
        {
          "id": "iterations",
          "label": "Refinement rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--iterations"
          },
          "doc": "Purpose: Request additional guide-tree and profile refinement rounds.\nValue: A nonnegative whole number of rounds; --iter is an alias.\nIf omitted: Zero refinement rounds unless --auto changes the setting.\nConditions: The text auto is rejected by this release. Separate caps limit guide or HMM updates.\nExample: Use 1 for one refinement round.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iterations"
          }
        },
        {
          "id": "tree_iterations",
          "label": "Guide-tree refinement cap",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--max-guidetree-iterations"
          },
          "doc": "Purpose: Limit how many requested rounds can rebuild the guide tree.\nValue: An integer maximum; zero disables guide-tree updates.\nIf omitted: The total iteration count provides the effective ordinary limit.\nConditions: For an iterated matrix in default initial mBed mode this cap must allow a guide-tree update.\nExample: Choose 1 with one requested round.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-guidetree-iterations"
          }
        },
        {
          "id": "hmm_iterations",
          "label": "HMM refinement cap or skip alignment",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--max-hmm-iterations"
          },
          "doc": "Purpose: Limit HMM updates within the requested iterations.\nValue: An integer maximum; a negative value requests the early stop after guide-tree handling on the ordinary route.\nIf omitted: Ordinary iteration count provides the limit; initial alignment normally runs.\nConditions: Use -1 with --full and explicit matrix/tree names to save intermediates and skip the main alignment. Check actual files even on success.\nExample: Use -1 for intermediates only, or 1 in a one-round refinement.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-hmm-iterations"
          }
        },
        {
          "id": "max_count",
          "label": "Maximum input sequence count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--maxnumseq"
          },
          "doc": "Purpose: Stop when the input exceeds a user-set number of sequences.\nValue: A maximum in records.\nIf omitted: Use the release's high built-in limit.\nConditions: A five-record file passed at 5 and failed at 4. A single ordinary input row still fails the aligner's separate minimum requirement.\nExample: Choose 5 for proteins.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxnumseq"
          }
        },
        {
          "id": "max_length",
          "label": "Maximum input record length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--maxseqlen"
          },
          "doc": "Purpose: Stop if an input sequence exceeds the configured size.\nValue: An integer maximum in input sequence characters.\nIf omitted: Use the built-in length limit.\nConditions: The fixture's longest record is 14 characters. Setting 10 rejects it before alignment.\nExample: Use 14 to include the longest artificial record.",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxseqlen"
          }
        },
        {
          "id": "auto",
          "label": "Choose settings from dataset size",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--auto"
          },
          "doc": "Purpose: Allow clustalo to adjust mBed and refinement using the input count.\nValue: A switch with no argument.\nIf omitted: Keep the usual defaults and the options you supplied.\nConditions: The release enables mBed and requests one iteration below 1,000 records or zero at and above 1,000. Its changes can override explicit settings.\nExample: Enable --auto and write verbose details to details.log on the five-record file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auto"
          }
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
            "position": 37,
            "prefix": "--threads"
          },
          "doc": "Purpose: Select the OpenMP worker count for this run.\nValue: A positive integer number of workers.\nIf omitted: Use the OpenMP runtime maximum for this build and environment.\nConditions: A count of zero is rejected. The checks used one or two workers on linux/arm64.\nExample: Use 2 for the two-thread example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "pseudo",
          "label": "Pseudo-count parameter file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--pseudo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read optional HH alignment parameter overrides from a file.\nValue: One parameter-name line followed by one numeric-value line for each setting. The name list is checked by the native parser.\nIf omitted: Use the aligner's initialized settings.\nConditions: An incomplete name/value pair is rejected. Match the release's accepted parameter names; an empty file supplies no settings.\nExample: Supply settings.txt containing pca on one line and 0.9 on the next.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pseudo"
          }
        },
        {
          "id": "log",
          "label": "Progress log path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Direct informational, verbose and debug output to a named file.\nValue: A job-relative text path. -l is the short spelling.\nIf omitted: Progress goes to the default stream when requested; diagnostics can still use stderr.\nConditions: Verbose stdout alignment needs a separate log destination. Existing log paths require --force and may be truncated before a later input failure.\nExample: Use details.log for an alignment written to stdout with --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log",
            "short": "-l"
          }
        },
        {
          "id": "verbose",
          "label": "Emit progress messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Show information about input, clustering and alignment.\nValue: A switch taking no argument. Native -v can be repeated as separate words to increase detail.\nIf omitted: Normal informational progress is suppressed.\nConditions: At top-level taf-clustal-omega -v is a package version query. Use explicit clustalo for native verbosity. Do not bundle native repeats as -vvv. Choose a file destination for the MSA or log.\nExample: Enable --verbose when the MSA is written to out.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "force",
          "label": "Overwrite protected output files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--force"
          },
          "doc": "Purpose: Permit replacement of a pre-existing MSA, guide tree, distance matrix or log.\nValue: A switch with no argument.\nIf omitted: Clustalo refuses to replace these protected filenames.\nConditions: Posterior and active cluster files can still overwrite existing files without this flag. Keep inputs and result paths distinct.\nExample: Enable --force in an isolated directory when out.fa should be replaced.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "ram",
          "label": "Memory limit for the MAC algorithm",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--MAC-RAM"
          },
          "doc": "Purpose: Set the memory allowance used when deciding whether to fall back to Viterbi.\nValue: Memory in MB for the native MAC algorithm.\nIf omitted: The included HH alignment code initializes the allowance to 8000 MB.\nConditions: This option does not cap total process RSS. A value of 128 produced a low-memory warning on the artificial input.\nExample: Use 128 to reproduce the warning in the packaged binary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--MAC-RAM"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "alignment_files",
          "label": "Aligned records",
          "doc": "Collect matching files created in the job directory. Read the MSA from stdout when the output path is omitted or from its requested name. A path of - is literal. Compare names, letter content and group columns against the input files.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.fa",
              "*.fasta",
              "*.aln",
              "*.sto",
              "*.msf",
              "*.phy",
              "*.selex",
              "*.vie",
              "-"
            ]
          }
        },
        {
          "id": "matrix_files",
          "label": "Pairwise matrix",
          "doc": "Collect matching files created in the job directory. The labeled square table starts with a record count. Initial aligned-row distances use identity over the shorter ungapped length; unaligned inputs use a k-tuple comparison. A percentage matrix changes the scale to 100*(1-distance). Two records can yield no matrix.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.dist",
              "*.mat"
            ]
          }
        },
        {
          "id": "tree_files",
          "label": "Guide tree",
          "doc": "Collect matching files created in the job directory. Newick labels identify the order of progressive alignment. Tree-order changes MSA row order. Two-row, pile-up or direct profile routes may skip a tree.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.dnd",
              "*.nwk"
            ]
          }
        },
        {
          "id": "logfile_files",
          "label": "Run log",
          "doc": "Collect matching files created in the job directory. A named log receives information/progress if enabled. Warnings and failures may still use stderr. A forced log can change even when a subsequent input check fails.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.log"
            ]
          }
        },
        {
          "id": "membership_files",
          "label": "mBed membership",
          "doc": "Collect matching files created in the job directory. Read each cluster number, object ordinal, original 0-based sequence index, identifier and branch path. Small inputs may produce no membership file. An active mBed run can replace an existing file without --force.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "group.txt",
              "*.clusters"
            ]
          }
        },
        {
          "id": "posterior_table_files",
          "label": "Per-sequence posterior summary",
          "doc": "Collect matching files created in the job directory. Each row describes a sequence against the final alignment model. Compare L1, L2, sum, sum/L1 and HH score against the original records. The calculation can be bypassed; if created the table can overwrite its old path.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.post"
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
          "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native diagnostics and warnings use stderr, while some option-parser errors also appear on stdout. Inspect the intended output files, especially on skip, small-input and fallback paths."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Repeated --hmm-in and separate repeated -v tokens are documented for manual use; each has one form field. Legacy ClustalW-style aliases use a conversion routine that can add --force, verbose output and CLUSTAL output. The form emits native spellings. Batch-internal model paths need separate availability in the job environment."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout and the listed conventional names in the job root. Hidden, nested, external or differently suffixed named outputs require separate retrieval. Format follows --outfmt independently of suffix. Stderr remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Native fixed linux/arm64 binary on artificial identified inputs, pass and reject cases, filesystem and stream outputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-check-01/result.json"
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
                "input": "long_version"
              },
              {
                "input": "input_file"
              },
              {
                "input": "profile1"
              },
              {
                "input": "profile2"
              },
              {
                "input": "is_profile"
              },
              {
                "input": "hmm"
              },
              {
                "input": "batch"
              },
              {
                "input": "dealign"
              },
              {
                "input": "seqtype"
              },
              {
                "input": "input_format"
              },
              {
                "input": "matrix_in"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_in"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "pileup"
              },
              {
                "input": "full"
              },
              {
                "input": "full_iter"
              },
              {
                "input": "cluster_size"
              },
              {
                "input": "cluster_out"
              },
              {
                "input": "trans"
              },
              {
                "input": "posterior"
              },
              {
                "input": "kimura"
              },
              {
                "input": "percent"
              },
              {
                "input": "output"
              },
              {
                "input": "output_format"
              },
              {
                "input": "resno"
              },
              {
                "input": "wrap"
              },
              {
                "input": "order"
              },
              {
                "input": "iterations"
              },
              {
                "input": "tree_iterations"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "max_count"
              },
              {
                "input": "max_length"
              },
              {
                "input": "auto"
              },
              {
                "input": "threads"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "log"
              },
              {
                "input": "verbose"
              },
              {
                "input": "force"
              },
              {
                "input": "ram"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "provide-input-or-query",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "version"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "long_version"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "long_version"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "profile1"
                  }
                }
              ]
            },
            "doc": "Give ordinary input, a first profile or a native query. A single first profile alone can exit without an MSA.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "matrix-mode",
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
                        "input": "full"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "full"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "iterations"
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "iterations"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "full_iter"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "full_iter"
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
                              "input": "tree_iterations"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "tree_iterations"
                              }
                            },
                            {
                              "op": "gt",
                              "ref": {
                                "input": "tree_iterations"
                              },
                              "value": 0
                            }
                          ]
                        }
                      ]
                    }
                  ]
                }
              ]
            },
            "doc": "To request a distance matrix, select full initial distances or an applicable full guide-tree iteration.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_out"
                  }
                }
              ]
            }
          },
          {
            "key": "verbose-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "log"
                  }
                }
              ]
            },
            "doc": "Choose an alignment file or a separate log when verbosity would mix progress and alignment on stdout.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "verbose"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "verbose"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "A specified worker count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                }
              ]
            }
          },
          {
            "key": "second-needs-first",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "profile1"
              }
            },
            "doc": "A second profile requires the first profile.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "profile2"
                  }
                }
              ]
            }
          },
          {
            "key": "only-two-sources",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "input_file"
                }
              }
            },
            "doc": "Two fixed profiles exclude ordinary sequence input.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "profile1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "profile2"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "one-guide-source",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "matrix_in"
                }
              }
            },
            "doc": "Choose either a matrix or an existing guide tree.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_in"
                  }
                }
              ]
            }
          },
          {
            "key": "guide-skips-distance-output",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "matrix_out"
                }
              }
            },
            "doc": "An input guide tree excludes distance matrix output.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_in"
                  }
                }
              ]
            }
          },
          {
            "key": "rebuild-guide",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "iterations"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "To read and write a guide tree, request at least one iteration.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_in"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_out"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "distance-scale",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "kimura"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "kimura"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "The program rejects percentage output with Kimura correction.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "percent"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "percent"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "iteration-count",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "iterations"
                  }
                },
                {
                  "op": "ge",
                  "ref": {
                    "input": "iterations"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "Use a nonnegative number of refinement rounds.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native command help",
            "doc": "Print the installed command's native flags and supported format spellings. No sequence source or output path is needed.",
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
                "input": "version"
              },
              {
                "input": "verbose"
              },
              {
                "input": "matrix_out"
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
                "doc": "Print the installed command's native flags and supported format spellings. No sequence source or output path is needed.",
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
              },
              {
                "key": "precedence",
                "doc": "Help exits before other queries, matrix mode and verbosity checks.",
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
                  },
                  {
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "bad.dist"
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
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/help/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/help-conflict/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Print 1.2.4 on stdout. For the package revision select the separate host version entry.",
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
                "input": "help"
              },
              {
                "input": "long_version"
              },
              {
                "input": "threads"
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
                "doc": "Print 1.2.4 on stdout. For the package revision select the separate host version entry.",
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
              },
              {
                "key": "before-long",
                "doc": "The short version wins over long version and the worker-count check.",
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
                  },
                  {
                    "ref": {
                      "input": "long_version"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 0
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
                            "input": "version"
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
                      "op": "not",
                      "arg": {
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
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/version/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/short-before-long/result.json"
            ]
          },
          {
            "key": "long-version",
            "label": "Read upstream build details",
            "doc": "Read the version, code name and build date of the executable. No sequence input is needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "long_version"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "verbose"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "long_version"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the version, code name and build date of the executable. No sequence input is needed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "long_version"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "before-analysis",
                "doc": "The long query exits before checking verbosity or worker count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "long_version"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-long-version",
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
                            "input": "long_version"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "long_version"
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
                          {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "version"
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
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/long-version/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/long-before-errors/result.json"
            ]
          },
          {
            "key": "ordinary-file",
            "label": "Align ordinary sequence records to a file",
            "doc": "Give at least two named sequences. The five-row FASTA example writes an MSA to out.fa in input order. Confirm that each aligned row retains its original non-gap letters. A path beginning with a sequence filename is not the wrapper's native command selector.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "seqtype"
              },
              {
                "input": "threads"
              },
              {
                "input": "force"
              },
              {
                "input": "input_format"
              },
              {
                "input": "order"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give at least two named sequences. The five-row FASTA example writes an MSA to out.fa in input order. Confirm that each aligned row retains its original non-gap letters. A path beginning with a sequence filename is not the wrapper's native command selector.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Specify the protein alphabet.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "seqtype"
                    },
                    "value": "Protein"
                  }
                ]
              },
              {
                "key": "dna",
                "doc": "Use three artificial DNA records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "seqtype"
                    },
                    "value": "DNA"
                  }
                ]
              },
              {
                "key": "rna",
                "doc": "Use three artificial RNA records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "rna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "seqtype"
                    },
                    "value": "RNA"
                  }
                ]
              },
              {
                "key": "workers",
                "doc": "Use two worker threads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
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
                "key": "overwrite",
                "doc": "Allow replacement of a pre-existing output file with the new MSA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "literal-dash",
                "doc": "Open a file literally named - in the job directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ordinary-file",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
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
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/file/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/type-protein/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/type-dna/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/type-rna/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/threads-two/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/replace-main/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/explicit-out-dash/result.json"
            ]
          },
          {
            "key": "stdout",
            "label": "Write the alignment to stdout",
            "doc": "Omit the alignment path and read capture.stdout. Verbose progress needs a separate named log to keep the stream readable.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "output"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              }
            ],
            "common": [
              {
                "input": "input_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Omit the alignment path and read capture.stdout. Verbose progress needs a separate named log to keep the stream readable.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  }
                ]
              },
              {
                "key": "with-log",
                "doc": "Keep the FASTA on stdout while recording progress separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "details.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "logfile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/stdout/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/stdout-with-log/result.json"
            ]
          },
          {
            "key": "two-profiles",
            "label": "Combine two groups with fixed columns",
            "doc": "Supply two previously aligned files without ordinary input. Strip columns that contain only gaps within a projected group to recover its original columns. An equal-width group with no gaps or a single-row profile needs --is-profile.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "profile1"
              },
              {
                "input": "profile2"
              },
              {
                "input": "output"
              },
              {
                "input": "input_file"
              },
              {
                "input": "is_profile"
              }
            ],
            "common": [
              {
                "input": "profile1"
              },
              {
                "input": "profile2"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two previously aligned files without ordinary input. Strip columns that contain only gaps within a projected group to recover its original columns. An equal-width group with no gaps or a single-row profile needs --is-profile.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "profile1"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "profile2"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  }
                ]
              },
              {
                "key": "flat",
                "doc": "Mark the ungapped equal-width left group as a profile.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "profile1"
                    },
                    "value": {
                      "class": "File",
                      "location": "flat.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "profile2"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "is_profile"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  }
                ]
              },
              {
                "key": "one-row",
                "doc": "Use a one-row second profile and preserve the first group's columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "profile1"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "profile2"
                    },
                    "value": {
                      "class": "File",
                      "location": "one.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "is_profile"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-two-profiles",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "profile1"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "profile2"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "input_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/profiles/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/flat-forced/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/one-as-profile/result.json"
            ]
          },
          {
            "key": "add-to-profile",
            "label": "Add a sequence set to an existing profile",
            "doc": "Supply two or more ordinary records and the first fixed group. The ordinary set is aligned and then joined with the profile. A lone ordinary record is rejected even with a profile present.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "profile1"
              },
              {
                "input": "profile2"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "profile1"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two or more ordinary records and the first fixed group. The ordinary set is aligned and then joined with the profile. A lone ordinary record is rejected even with a profile present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "profile1"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-add-to-profile",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "profile1"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "profile2"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/add-profile/result.json"
            ]
          },
          {
            "key": "initial-distances",
            "label": "Save initial distances and guide tree",
            "doc": "Use a complete initial matrix on at least three ordinary records. Match matrix names and row order to the original input. For aligned.fa, rowA and rowB share seven matching residues over a shorter ungapped length of eight. --percent-id gives 87.5 and distance gives 0.125.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "percent"
              },
              {
                "input": "kimura"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a complete initial matrix on at least three ordinary records. Match matrix names and row order to the original input. For aligned.fa, rowA and rowB share seven matching residues over a shorter ungapped length of eight. --percent-id gives 87.5 and distance gives 0.125.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              },
              {
                "key": "percent",
                "doc": "Express the initial aligned-row distances as percentages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  },
                  {
                    "ref": {
                      "input": "percent"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "kimura",
                "doc": "Write corrected distances for the same aligned rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  },
                  {
                    "ref": {
                      "input": "kimura"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "unaligned",
                "doc": "Save the k-tuple matrix and guide tree for raw input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              },
              {
                "key": "raw-percent",
                "doc": "The copper/amber value is 76.923077 for raw input; directly counting the final MSA gives 84.615385%.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  },
                  {
                    "ref": {
                      "input": "percent"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-initial-distances",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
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
                            "input": "full"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "full"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_out"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "matrix",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/aligned-distance/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/aligned-percent/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/aligned-kimura/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/full-raw/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/raw-percent/result.json"
            ]
          },
          {
            "key": "dealign",
            "label": "Discard gaps from an existing alignment",
            "doc": "An ordinary gapped file can influence the initial distances and guide the new alignment. Use --dealign to remove that information. The fixture's rowA/rowB initial distance changes from 0.125 to 0.5.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "dealign"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "dealign"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "An ordinary gapped file can influence the initial distances and guide the new alignment. Use --dealign to remove that information. The fixture's rowA/rowB initial distance changes from 0.125 to 0.5.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  },
                  {
                    "ref": {
                      "input": "dealign"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-dealign",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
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
                            "input": "dealign"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "dealign"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "matrix",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/aligned-dealign/result.json"
            ]
          },
          {
            "key": "guide-only",
            "label": "Save distances and tree without a final alignment",
            "doc": "Use a negative HMM iteration cap with five ordinary sequences, --full and two output names. No primary MSA is written, even if an alignment output name is supplied. Inspect the matrix and Newick tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a negative HMM iteration cap with five ordinary sequences, --full and two output names. No primary MSA is written, even if an alignment output name is supplied. Inspect the matrix and Newick tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  },
                  {
                    "ref": {
                      "input": "hmm_iterations"
                    },
                    "value": -1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-guide-only",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "hmm_iterations"
                          }
                        },
                        {
                          "op": "lt",
                          "ref": {
                            "input": "hmm_iterations"
                          },
                          "value": 0
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "full"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "full"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_out"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tree",
              "matrix"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/iter-separated-negative-cap/result.json"
            ]
          },
          {
            "key": "reuse-guide",
            "label": "Use an existing Newick guide tree",
            "doc": "Prepare guide.dnd from the same labeled inputs. The alignment is rebuilt using the supplied tree. To save a new guide tree as well, request an iteration.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "tree_in"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "iterations"
              },
              {
                "input": "full_iter"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "tree_in"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare guide.dnd from the same labeled inputs. The alignment is rebuilt using the supplied tree. To save a new guide tree as well, request an iteration.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "tree_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "guide.dnd"
                    }
                  }
                ]
              },
              {
                "key": "refine",
                "doc": "Read the tree and write the guide from one refinement round.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "tree_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "guide.dnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "new.dnd"
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "full_iter"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reuse-guide",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_in"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/input-guide/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/iter-guide/result.json"
            ]
          },
          {
            "key": "reuse-matrix",
            "label": "Start from a saved distance matrix",
            "doc": "Supply matching labeled sequences and an actual distance matrix from the full calculation. Numeric rounding when saving and reading text may slightly change the last digits of subsequent Newick branch lengths.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_in"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "matrix_in"
              },
              {
                "input": "tree_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply matching labeled sequences and an actual distance matrix from the full calculation. Numeric rounding when saving and reading text may slightly change the last digits of subsequent Newick branch lengths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "matrix_in"
                    },
                    "value": {
                      "class": "File",
                      "location": "pairs.dist"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "new.dnd"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reuse-matrix",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix_in"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/input-matrix/result.json"
            ]
          },
          {
            "key": "refine",
            "label": "Refine the guide tree and background alignment",
            "doc": "Choose a positive number of refinement rounds. Separate caps determine how many times each update can happen. To save an iterated full matrix, allow a guide-tree update and use --full-iter.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "iterations"
              },
              {
                "input": "tree_iterations"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "full_iter"
              },
              {
                "input": "matrix_out"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "iterations"
              },
              {
                "input": "tree_iterations"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a positive number of refinement rounds. Separate caps determine how many times each update can happen. To save an iterated full matrix, allow a guide-tree update and use --full-iter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "tree_iterations"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "hmm_iterations"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "iterated-matrix",
                "doc": "Compute and save the full matrix during refinement.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "full_iter"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refine",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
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
                            "input": "iterations"
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "iterations"
                          },
                          "value": 0
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "matrix"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/iter-one/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/iter-matrix/result.json"
            ]
          },
          {
            "key": "sequential",
            "label": "Align sequences sequentially",
            "doc": "Choose the pile-up route for ordinary input. With the five-record fixture this writes the MSA. The early return skips separate matrix, tree, posterior and membership files even if requested.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "pileup"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "pileup"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the pile-up route for ordinary input. With the five-record fixture this writes the MSA. The early return skips separate matrix, tree, posterior and membership files even if requested.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "pileup"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequential",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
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
                            "input": "pileup"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pileup"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/pileup/result.json"
            ]
          },
          {
            "key": "membership",
            "label": "Inspect mBed cluster assignments",
            "doc": "Ask for membership with a soft cluster size below the input count. In the five-record fixture size 2 gives four clusters. Each member lists its original zero-based row index; a small default-size run may produce no membership file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "cluster_size"
              },
              {
                "input": "cluster_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "cluster_size"
              },
              {
                "input": "cluster_out"
              },
              {
                "input": "tree_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Ask for membership with a soft cluster size below the input count. In the five-record fixture size 2 gives four clusters. Each member lists its original zero-based row index; a small default-size run may produce no membership file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "cluster_size"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "cluster_out"
                    },
                    "value": "group.txt"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-membership",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cluster_out"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cluster_size"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "membership",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/clusters/result.json"
            ]
          },
          {
            "key": "posterior",
            "label": "Read posterior summaries by input sequence",
            "doc": "Write one row per sequence using the final alignment model. L1 is the stored input string length, which includes gaps in a gapped input. Read sum/L1 separately from the HH score. The active writer can replace an existing posterior file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "posterior"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "posterior"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write one row per sequence using the final alignment model. L1 is the stored input string length, which includes gaps in a gapped input. Read sum/L1 separately from the HH score. The active writer can replace an existing posterior file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "posterior"
                    },
                    "value": "site.post"
                  }
                ]
              },
              {
                "key": "gapped",
                "doc": "Read L1=10 for each original gapped row, including rowB with only eight non-gap characters.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "posterior"
                    },
                    "value": "site.post"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-posterior",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "posterior"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "posterior-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/posterior/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/posterior-aligned/result.json"
            ]
          },
          {
            "key": "background",
            "label": "Use a supplied background model",
            "doc": "Prepare one HMMER2/3 protein model and ordinary protein records. The uniform artificial HMM shifts the gap in amber on this test. Repeating the global switch warns that only the first supplied model is used.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "hmm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "hmm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one HMMER2/3 protein model and ordinary protein records. The uniform artificial HMM shifts the gap in amber on this test. Repeating the global switch warns that only the first supplied model is used.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "hmm"
                    },
                    "value": {
                      "class": "File",
                      "location": "uniform.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "details.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-background",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "hmm"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "logfile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/hmm/result.json"
            ]
          },
          {
            "key": "batch-models",
            "label": "Read per-sequence background assignments",
            "doc": "Prepare a batch file with one sequence identifier and its job-visible model paths per line. For the example, make uniform.hmm separately available as /in/uniform.hmm as recorded in batch.txt. Missing references can emit warnings and still create an MSA. Inspect stderr and compare rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "batch"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "batch"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a batch file with one sequence identifier and its job-visible model paths per line. For the example, make uniform.hmm separately available as /in/uniform.hmm as recorded in batch.txt. Missing references can emit warnings and still create an MSA. Inspect stderr and compare rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": {
                      "class": "File",
                      "location": "batch.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "details.log"
                  }
                ]
              },
              {
                "key": "no-model-paths",
                "doc": "The five identifiers without paths supply no external models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": {
                      "class": "File",
                      "location": "labels-only.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-batch-models",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "batch"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "logfile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/batch/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/labels-only-batch/result.json"
            ]
          },
          {
            "key": "pseudo-counts",
            "label": "Read explicit pseudo-count parameters",
            "doc": "Supply a settings file with each name and numeric value on successive lines. The artificial settings file selects pca and 0.9. An orphan parameter-name line is rejected.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "pseudo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a settings file with each name and numeric value on successive lines. The artificial settings file selects pca and 0.9. An orphan parameter-name line is rejected.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": {
                      "class": "File",
                      "location": "settings.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pseudo-counts",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pseudo"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-02/pseudo/result.json"
            ]
          },
          {
            "key": "format",
            "label": "Choose an alignment reader or writer",
            "doc": "Use explicit formats or autodetection. PHYLIP truncates long names at ten characters. To reread this release's Vienna output choose FASTA or autodetection. For MSF, supply positive weights; this writer's own negative weights fail its reader.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "output_format"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "input_format"
              },
              {
                "input": "resno"
              },
              {
                "input": "wrap"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "output_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use explicit formats or autodetection. PHYLIP truncates long names at ten characters. To reread this release's Vienna output choose FASTA or autodetection. For MSF, supply positive weights; this writer's own negative weights fail its reader.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "stockholm"
                  }
                ]
              },
              {
                "key": "weighted-msf",
                "doc": "Read an MSF file with five positive weights and write FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "weighted.msf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "input_format"
                    },
                    "value": "msf"
                  }
                ]
              },
              {
                "key": "wrapped-clu",
                "doc": "Write two CLUSTAL blocks with cumulative ungapped counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "clu"
                  },
                  {
                    "ref": {
                      "input": "resno"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "wrap"
                    },
                    "value": 7
                  }
                ]
              },
              {
                "key": "vienna-as-fasta",
                "doc": "Read the unwrapped Vienna output by explicitly selecting its FASTA-compatible representation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "vienna.file"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "input_format"
                    },
                    "value": "fasta"
                  }
                ]
              },
              {
                "key": "long-names",
                "doc": "Two distinct names sharing a ten-character prefix are rendered identically by this PHYLIP writer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "longids.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "phylip"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-format",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "output_format"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "input_format"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/write-stockholm/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/weighted-msf/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/residue-numbers/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/read-vienna-as-fa/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/long-ids/result.json"
            ]
          },
          {
            "key": "row-order",
            "label": "Inspect alignment rows in guide-tree order",
            "doc": "For the five identifiers tree order starts indigo, amber, silver, copper, jade. Use the same tree and sequence names to compare rows with input order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "order"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "order"
              },
              {
                "input": "tree_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For the five identifiers tree order starts indigo, amber, silver, copper, jade. Use the same tree and sequence names to compare rows with input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "order"
                    },
                    "value": "tree-order"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              },
              {
                "key": "input-order",
                "doc": "Preserve original record order explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "order"
                    },
                    "value": "input-order"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-row-order",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "order"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/tree-order/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/input-order/result.json"
            ]
          },
          {
            "key": "limits",
            "label": "Limit count and length before alignment",
            "doc": "Choose input count and length ceilings. This fixture has five sequences with a longest original row of 14 characters. Both exact boundaries pass.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "max_count"
              },
              {
                "input": "max_length"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "max_count"
              },
              {
                "input": "max_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose input count and length ceilings. This fixture has five sequences with a longest original row of 14 characters. Both exact boundaries pass.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "max_count"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 14
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-limits",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_count"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_length"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/limits/result.json"
            ]
          },
          {
            "key": "auto",
            "label": "Inspect automatically selected settings",
            "doc": "Use the release's size-based mode and a named verbose log. In the five-record fixture, the log records mBed and one refinement round.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "auto"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "auto"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the release's size-based mode and a named verbose log. In the five-record fixture, the log records mBed and one refinement round.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "auto"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "details.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-auto",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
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
                            "input": "auto"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "auto"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "logfile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/automatic/result.json"
            ]
          },
          {
            "key": "advanced",
            "label": "Select native memory or transitivity settings",
            "doc": "The MAC allowance is expressed in MB and can change the internal algorithm; 128 MB produced a warning on this small input. Transitivity is an accepted integer setting; values 0 and 1 produced the same tested distances and guide tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "ram"
              },
              {
                "input": "profile1"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "long_version"
              },
              {
                "input": "hmm_iterations"
              },
              {
                "input": "trans"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              }
            ],
            "common": [
              {
                "input": "input_file"
              },
              {
                "input": "output"
              },
              {
                "input": "ram"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The MAC allowance is expressed in MB and can change the internal algorithm; 128 MB produced a warning on this small input. Transitivity is an accepted integer setting; values 0 and 1 produced the same tested distances and guide tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "ram"
                    },
                    "value": 128
                  }
                ]
              },
              {
                "key": "transitivity",
                "doc": "Compare trans=1 with the ordinary full-distance request.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "trans"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-advanced",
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
                            "input": "input_file"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "profile1"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
                            "args": [
                              {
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
                              {
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "version"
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
                                "op": "all",
                                "args": [
                                  {
                                    "op": "defined",
                                    "ref": {
                                      "input": "long_version"
                                    }
                                  },
                                  {
                                    "op": "eq",
                                    "ref": {
                                      "input": "long_version"
                                    },
                                    "value": true
                                  }
                                ]
                              }
                            ]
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
                                  "input": "hmm_iterations"
                                }
                              },
                              {
                                "op": "lt",
                                "ref": {
                                  "input": "hmm_iterations"
                                },
                                "value": 0
                              }
                            ]
                          }
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ram"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "trans"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "matrix",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/memory-cap/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/trans-sidecars/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native diagnostics and warnings use stderr, while some option-parser errors also appear on stdout. Inspect the intended output files, especially on skip, small-input and fallback paths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "alignment",
            "label": "Aligned records",
            "doc": "Read the MSA from stdout when the output path is omitted or from its requested name. A path of - is literal. Compare names, letter content and group columns against the input files.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "output"
            }
          },
          {
            "key": "matrix",
            "label": "Pairwise matrix",
            "doc": "The labeled square table starts with a record count. Initial aligned-row distances use identity over the shorter ungapped length; unaligned inputs use a k-tuple comparison. A percentage matrix changes the scale to 100*(1-distance). Two records can yield no matrix.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "matrix_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "matrix_out"
            }
          },
          {
            "key": "tree",
            "label": "Guide tree",
            "doc": "Newick labels identify the order of progressive alignment. Tree-order changes MSA row order. Two-row, pile-up or direct profile routes may skip a tree.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "tree_out"
            }
          },
          {
            "key": "logfile",
            "label": "Run log",
            "doc": "A named log receives information/progress if enabled. Warnings and failures may still use stderr. A forced log can change even when a subsequent input check fails.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "log"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "log"
            }
          },
          {
            "key": "membership",
            "label": "mBed membership",
            "doc": "Read each cluster number, object ordinal, original 0-based sequence index, identifier and branch path. Small inputs may produce no membership file. An active mBed run can replace an existing file without --force.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cluster_out"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "cluster_out"
            }
          },
          {
            "key": "posterior-table",
            "label": "Per-sequence posterior summary",
            "doc": "Each row describes a sequence against the final alignment model. Compare L1, L2, sum, sum/L1 and HH score against the original records. The calculation can be bypassed; if created the table can overwrite its old path.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "posterior"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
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
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "version"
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
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "long_version"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "long_version"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                }
              ]
            },
            "pathFrom": {
              "input": "posterior"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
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
      "id": "#stdin",
      "class": "CommandLineTool",
      "label": "Align a finite input stream",
      "doc": "Feed an ordinary sequence or aligned file on stdin using -i -. The CWL adapter connects the required file to stdin. Omit the output path to receive the MSA on stdout. Supply a separate log for verbose stdout.",
      "baseCommand": [
        "taf-clustal-omega",
        "clustalo",
        "-i",
        "-"
      ],
      "inputs": [
        {
          "id": "dealign",
          "label": "Discard existing sequence alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--dealign"
          },
          "doc": "Purpose: Remove input gap information before starting an ordinary sequence alignment.\nValue: A switch with no argument.\nIf omitted: Clustalo recognizes already aligned input and uses the corresponding alignment-based procedure.\nConditions: For the aligned toy input this changes the initial rowA/rowB distance from 0.125 to 0.5. It is distinct from preserving columns of fixed profiles.\nExample: Enable --dealign for aligned.fa to start from ungapped rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dealign"
          }
        },
        {
          "id": "seqtype",
          "label": "Sequence alphabet",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "Protein",
                "RNA",
                "DNA"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--seqtype"
          },
          "doc": "Purpose: Select the input alphabet explicitly.\nValue: Protein for amino acids, RNA for RNA letters or DNA for DNA letters. -t is the short spelling.\nIf omitted: The reader infers the sequence type.\nConditions: Choose the alphabet of the provided records. A filename extension alone does not determine the type.\nExample: Choose RNA when supplying rna.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seqtype",
            "short": "-t"
          }
        },
        {
          "id": "input_format",
          "label": "Input encoding",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--infmt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a reader explicitly when the input encoding is known.\nValue: The advertised spellings are a2m, fa, fasta, clu, clustal, msf, phy, phylip, selex, st, stockholm, vie or vienna. FASTA/A2M is header based, CLUSTAL block based, MSF weighted, PHYLIP fixed-name, SELEX/Stockholm alignment tables and Vienna unwrapped FASTA.\nIf omitted: Clustalo detects the input encoding from the file.\nConditions: Native MSF output has invalid negative weights for this reader. Positive-weight MSF reads successfully. The Vienna writer's output reads with fasta or autodetection; explicit vie/vienna reported zero sequences.\nExample: Choose msf for the positive-weight weighted.msf fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infmt"
          }
        },
        {
          "id": "matrix_out",
          "label": "Distance or identity matrix path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 14,
            "prefix": "--distmat-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the labeled pairwise comparison matrix where the active route computes it.\nValue: A new job-relative filename. The first line is the number of rows.\nIf omitted: The distance matrix is used internally and no file is requested.\nConditions: Use --full, or a positive iteration count with --full-iter and at least one guide iteration. A supplied guide tree excludes matrix output. Two sequences and bypassed routes can skip the file.\nExample: Use pairs.dist and enable --full.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distmat-out"
          }
        },
        {
          "id": "tree_out",
          "label": "Guide tree output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--guidetree-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the guide tree used for progressive alignment when the chosen route constructs one.\nValue: A new relative path for a Newick tree with sequence labels and branch lengths.\nIf omitted: The guide tree is used internally.\nConditions: With only two sequences the tested route omitted the tree. A clustering guide does not establish an evolutionary history.\nExample: Use guide.dnd with the five-row protein fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--guidetree-out"
          }
        },
        {
          "id": "full",
          "label": "Full initial distance calculation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--full"
          },
          "doc": "Purpose: Request all pairwise distances for the initial guide tree.\nValue: A switch with no argument.\nIf omitted: The normal initial setting is mBed. A small ordinary input may turn it off after option validation.\nConditions: Required for an initial complete distance file. Full calculations can cost more time and memory as the number of rows grows.\nExample: Enable --full when writing pairs.dist.",
          "taffish:cli": {
            "origin": "local",
            "long": "--full"
          }
        },
        {
          "id": "percent",
          "label": "Express matrix values as percentages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--percent-id"
          },
          "doc": "Purpose: Report 100 times one minus the distance in the saved matrix.\nValue: A switch with no argument.\nIf omitted: Write distances, with zero diagonal.\nConditions: Exclude --use-kimura. For aligned input the identity denominator is the shorter ungapped length. On unaligned input these values derive from k-tuple distances and can differ from the final MSA's pairwise identity.\nExample: Enable --percent-id with aligned.fa and inspect 87.5 for rowA versus rowB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--percent-id"
          }
        },
        {
          "id": "output",
          "label": "Alignment output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the computed MSA to a named file.\nValue: A relative filename. -o and --out are aliases.\nIf omitted: The main alignment goes to stdout for a regular alignment.\nConditions: The native value - creates a file literally named -. Use omission for stdout. Existing files require --force. In tree-only, direct single-profile and other skipped-output cases a zero exit can leave the file absent.\nExample: Use out.fa for the main MSA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile",
            "short": "-o"
          }
        },
        {
          "id": "output_format",
          "label": "Alignment output format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--outfmt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how aligned names, letters and gaps are serialized.\nValue: Use a2m, fa, fasta, clu, clustal, msf, phy, phylip, selex, st, stockholm, vie or vienna. FASTA/A2M uses headers, CLUSTAL writes blocks, MSF adds a weight table, PHYLIP fixed-width labels, Stockholm/SELEX tables and Vienna unwrapped FASTA.\nIf omitted: The writer uses FASTA.\nConditions: PHYLIP can truncate different names to the same 10 characters. MSF from this release has negative weights that its own reader rejects. Check actual file contents independently of the extension.\nExample: Choose stockholm to write a Stockholm table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfmt"
          }
        },
        {
          "id": "resno",
          "label": "Annotate CLUSTAL blocks with residue counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--residuenumber"
          },
          "doc": "Purpose: Add each row's cumulative count of non-gap residues to CLUSTAL output.\nValue: A switch with no argument. --resno is an alias.\nIf omitted: Omit these end-of-block counts.\nConditions: Use a CLUSTAL output format. Gapped and ungapped rows can have different counts in the same block.\nExample: Enable --residuenumber with clu and a wrap width of 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--residuenumber"
          }
        },
        {
          "id": "wrap",
          "label": "Residues per output line",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--wrap"
          },
          "doc": "Purpose: Set the line width for writers that support wrapping.\nValue: An integer in residues per line, normally positive.\nIf omitted: The release initializes the width to 60.\nConditions: Handling depends on the writer. Vienna intentionally writes an unwrapped sequence line.\nExample: Use 7 in a CLUSTAL alignment to compare two blocks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--wrap"
          }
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
            "position": 37,
            "prefix": "--threads"
          },
          "doc": "Purpose: Select the OpenMP worker count for this run.\nValue: A positive integer number of workers.\nIf omitted: Use the OpenMP runtime maximum for this build and environment.\nConditions: A count of zero is rejected. The checks used one or two workers on linux/arm64.\nExample: Use 2 for the two-thread example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "log",
          "label": "Progress log path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Direct informational, verbose and debug output to a named file.\nValue: A job-relative text path. -l is the short spelling.\nIf omitted: Progress goes to the default stream when requested; diagnostics can still use stderr.\nConditions: Verbose stdout alignment needs a separate log destination. Existing log paths require --force and may be truncated before a later input failure.\nExample: Use details.log for an alignment written to stdout with --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log",
            "short": "-l"
          }
        },
        {
          "id": "verbose",
          "label": "Emit progress messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Show information about input, clustering and alignment.\nValue: A switch taking no argument. Native -v can be repeated as separate words to increase detail.\nIf omitted: Normal informational progress is suppressed.\nConditions: At top-level taf-clustal-omega -v is a package version query. Use explicit clustalo for native verbosity. Do not bundle native repeats as -vvv. Choose a file destination for the MSA or log.\nExample: Enable --verbose when the MSA is written to out.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "force",
          "label": "Overwrite protected output files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--force"
          },
          "doc": "Purpose: Permit replacement of a pre-existing MSA, guide tree, distance matrix or log.\nValue: A switch with no argument.\nIf omitted: Clustalo refuses to replace these protected filenames.\nConditions: Posterior and active cluster files can still overwrite existing files without this flag. Keep inputs and result paths distinct.\nExample: Enable --force in an isolated directory when out.fa should be replaced.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force"
          }
        },
        {
          "id": "stream_source",
          "label": "Source of the finite stream",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide bytes for native -i - without adding a sequence filename argument.\nValue: One readable finite sequence file, such as a FASTA file with at least two labeled rows.\nIf omitted: Required for this CWL adapter; a terminal can pipe finite data directly.\nConditions: The runner must connect stdin and make any separate named output locations available.\nExample: Use proteins.fa as the source of the stream."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "alignment_files",
          "label": "Aligned records",
          "doc": "Collect matching files created in the job directory. Read the MSA from stdout when the output path is omitted or from its requested name. A path of - is literal. Compare names, letter content and group columns against the input files.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.fa",
              "*.fasta",
              "*.aln",
              "*.sto",
              "*.msf",
              "*.phy",
              "*.selex",
              "*.vie",
              "-"
            ]
          }
        },
        {
          "id": "matrix_files",
          "label": "Pairwise matrix",
          "doc": "Collect matching files created in the job directory. The labeled square table starts with a record count. Initial aligned-row distances use identity over the shorter ungapped length; unaligned inputs use a k-tuple comparison. A percentage matrix changes the scale to 100*(1-distance). Two records can yield no matrix.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.dist",
              "*.mat"
            ]
          }
        },
        {
          "id": "tree_files",
          "label": "Guide tree",
          "doc": "Collect matching files created in the job directory. Newick labels identify the order of progressive alignment. Tree-order changes MSA row order. Two-row, pile-up or direct profile routes may skip a tree.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.dnd",
              "*.nwk"
            ]
          }
        },
        {
          "id": "logfile_files",
          "label": "Run log",
          "doc": "Collect matching files created in the job directory. A named log receives information/progress if enabled. Warnings and failures may still use stderr. A forced log can change even when a subsequent input check fails.",
          "type": {
            "type": "array",
            "items": "File"
          },
          "outputBinding": {
            "glob": [
              "*.log"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "One finite stream of sequences. The explicit -i - operand consumes stdin through the released wrapper. The CWL file is redirected without using a positional filename."
        },
        "stdout": {
          "role": "mixed",
          "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native diagnostics and warnings use stderr, while some option-parser errors also appear on stdout. Inspect the intended output files, especially on skip, small-input and fallback paths."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This stream adapter binds data, format, output, worker, log and initial-distance controls. Additional native switches are documented in the full clustalo entry and can be used manually with -i -."
        ],
        "missingOutputs": [
          "CWL collects capture.stdout and the listed conventional names in the job root. Hidden, nested, external or differently suffixed named outputs require separate retrieval. Format follows --outfmt independently of suffix. Stderr remains in the runner log."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Native fixed linux/arm64 binary on artificial identified inputs, pass and reject cases, filesystem and stream outputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-check-01/result.json"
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
                "input": "dealign"
              },
              {
                "input": "seqtype"
              },
              {
                "input": "input_format"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "full"
              },
              {
                "input": "percent"
              },
              {
                "input": "output"
              },
              {
                "input": "output_format"
              },
              {
                "input": "resno"
              },
              {
                "input": "wrap"
              },
              {
                "input": "threads"
              },
              {
                "input": "log"
              },
              {
                "input": "verbose"
              },
              {
                "input": "force"
              },
              {
                "input": "stream_source"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "matrix-mode",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "full"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "full"
                  },
                  "value": true
                }
              ]
            },
            "doc": "To request a distance matrix, select full initial distances or an applicable full guide-tree iteration.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_out"
              }
            }
          },
          {
            "key": "verbose-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "output"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "log"
                  }
                }
              ]
            },
            "doc": "Choose an alignment file or a separate log when verbosity would mix progress and alignment on stdout.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "verbose"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "verbose"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "threads"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "threads"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "A specified worker count must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "stream-stdout",
            "label": "Align a finite stream and read stdout",
            "doc": "Connect the bytes of proteins.fa to native -i -. Omit the output name to read the FASTA from capture.stdout. To combine verbosity with stdout, choose a separate log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite input stream. CWL opens the chosen source File and passes its bytes on stdin to clustalo -i -."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "input_format"
              },
              {
                "input": "seqtype"
              },
              {
                "input": "threads"
              },
              {
                "input": "resno"
              },
              {
                "input": "wrap"
              },
              {
                "input": "output"
              },
              {
                "input": "output_format"
              },
              {
                "input": "verbose"
              },
              {
                "input": "log"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Connect the bytes of proteins.fa to native -i -. Omit the output name to read the FASTA from capture.stdout. To combine verbosity with stdout, choose a separate log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "proteins.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  }
                ]
              },
              {
                "key": "clustal",
                "doc": "Write CLUSTAL blocks to the captured stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "proteins.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "clu"
                  }
                ]
              },
              {
                "key": "log",
                "doc": "Keep progress in details.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "proteins.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log"
                    },
                    "value": "details.log"
                  }
                ]
              },
              {
                "key": "blocks",
                "doc": "Feed the protein FASTA through stdin and write two CLUSTAL blocks with ungapped residue counts using two threads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "proteins.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "seqtype"
                    },
                    "value": "Protein"
                  },
                  {
                    "ref": {
                      "input": "input_format"
                    },
                    "value": "fasta"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "clu"
                  },
                  {
                    "ref": {
                      "input": "resno"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "wrap"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-stdout",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "logfile"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/stdin/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/stdin-clu/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/stdin-verbose/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/stdin-residue-blocks/result.json"
            ]
          },
          {
            "key": "stream-file",
            "label": "Align a finite stream to a named file",
            "doc": "Stream the records into the process and write a named MSA in the working directory. The second example also saves distances and the guide tree using the gapped input's original column information.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite input stream. CWL opens the chosen source File and passes its bytes on stdin to clustalo -i -."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "output"
              },
              {
                "input": "dealign"
              },
              {
                "input": "percent"
              },
              {
                "input": "force"
              },
              {
                "input": "output_format"
              },
              {
                "input": "full"
              },
              {
                "input": "matrix_out"
              },
              {
                "input": "tree_out"
              },
              {
                "input": "seqtype"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stream the records into the process and write a named MSA in the working directory. The second example also saves distances and the guide tree using the gapped input's original column information.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "proteins.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  }
                ]
              },
              {
                "key": "matrix",
                "doc": "Supply aligned.fa on stdin, retain the MSA and save the uncorrected pairwise distance matrix and tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "aligned.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "tree_out"
                    },
                    "value": "guide.dnd"
                  }
                ]
              },
              {
                "key": "dealigned-percent",
                "doc": "Remove input gaps, replace the old out.fa, and save the k-tuple based percentage matrix. The first pair is 50 percent on this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "aligned.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "full"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dealign"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "percent"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_out"
                    },
                    "value": "pairs.dist"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rna",
                "doc": "Supply rna.fa through stdin and explicitly select the RNA alphabet.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "rna.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "rna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "seqtype"
                    },
                    "value": "RNA"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream-file",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
                  "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "alignment",
              "matrix",
              "tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-01/stdin-file/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-03/stdin-tree/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/stdin-dealigned-percent/result.json",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/native-04/stdin-rna/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "For an ordinary alignment with no output path the primary MSA goes to stdout. With a named output, verbose progress may use stdout. Native help and build queries print here.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native diagnostics and warnings use stderr, while some option-parser errors also appear on stdout. Inspect the intended output files, especially on skip, small-input and fallback paths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "alignment",
            "label": "Aligned records",
            "doc": "Read the MSA from stdout when the output path is omitted or from its requested name. A path of - is literal. Compare names, letter content and group columns against the input files.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output"
              }
            },
            "pathFrom": {
              "input": "output"
            }
          },
          {
            "key": "matrix",
            "label": "Pairwise matrix",
            "doc": "The labeled square table starts with a record count. Initial aligned-row distances use identity over the shorter ungapped length; unaligned inputs use a k-tuple comparison. A percentage matrix changes the scale to 100*(1-distance). Two records can yield no matrix.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_out"
              }
            },
            "pathFrom": {
              "input": "matrix_out"
            }
          },
          {
            "key": "tree",
            "label": "Guide tree",
            "doc": "Newick labels identify the order of progressive alignment. Tree-order changes MSA row order. Two-row, pile-up or direct profile routes may skip a tree.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "tree_out"
              }
            },
            "pathFrom": {
              "input": "tree_out"
            }
          },
          {
            "key": "logfile",
            "label": "Run log",
            "doc": "A named log receives information/progress if enabled. Warnings and failures may still use stderr. A forced log can change even when a subsequent input check fails.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/image-02/help/stdout",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/mymain.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/source/debian/src/clustal-omega.c",
              "../../../../../../logs/bio/tools/clustal-omega/1.2.4-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log"
              }
            },
            "pathFrom": {
              "input": "log"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stdin": "$(inputs.stream_source.path)",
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
