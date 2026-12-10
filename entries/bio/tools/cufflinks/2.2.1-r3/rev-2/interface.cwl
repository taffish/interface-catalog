{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "Fixed TAFFISH v2.2.1-r3 launcher, its indexed linux/amd64 image, 28 native help queries, upstream source and the packaged Python 3 merge script. Seven public suite commands, three host queries and the default-assembler shortcut. GffRead is a distinct Hub App. The package's taf-cufflinks-smoke is a maintainer check. Docker and Podman explicitly request linux/amd64. Native output tests used the digest-pinned Docker image under amd64 emulation with invented transcript models.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cufflinks",
    "name": "cufflinks",
    "version": "2.2.1-r3",
    "command": "taf-cufflinks"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Cufflinks task",
      "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam. Select the default-assembly shortcut for an option-leading call after --.",
      "baseCommand": [
        "taf-cufflinks",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam.",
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
          "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher diagnostics on stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#cufflinks",
            "#cuffcompare",
            "#cuffmerge",
            "#cuffquant",
            "#cuffdiff",
            "#cuffnorm",
            "#gtf-to-sam",
            "#package-version",
            "#compile-preview",
            "#default-assembly"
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
            "label": "Choose a Cufflinks task",
            "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam.",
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
                "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/host-01/help"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read TAFFISH package usage on stdout. Select cufflinks for assembly, cuffcompare for comparing models, cuffmerge for merging assemblies, cuffquant for a CXB, cuffdiff for tests, cuffnorm for normalized matrices, or gtf_to_sam for model alignment records. A bare filename in wrapper command mode selects an executable. For default assembly with options the tagged launcher also accepts taf-cufflinks -- -o out reads.bam.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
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
      "label": "Read the wrapper version",
      "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query.",
      "baseCommand": [
        "taf-cufflinks",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query.",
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
          "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher diagnostics on stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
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
            "label": "Read the wrapper version",
            "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query.",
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
                "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/host-01/version"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH release and repository on stdout. Short spelling is -v. The native merge script has its own distinct version query.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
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
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the generated launcher",
      "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile.",
      "baseCommand": [
        "taf-cufflinks",
        "--compile",
        "cufflinks"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile.",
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
          "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect launcher diagnostics on stderr."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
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
            "label": "Preview the generated launcher",
            "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile.",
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
                "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/host-01/compile-native"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read generated shell on stdout without starting a backend. To preview a named job manually, append the executable and its options after --compile.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect launcher diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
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
      "id": "#cufflinks",
      "class": "CommandLineTool",
      "label": "Assemble and quantify transcripts",
      "doc": "Use a coordinate-sorted SAM or BAM on the same genome as any GTF. Spliced alignments normally carry XS strand tags. De novo assembly estimates supported transcripts. Reference-only mode quantifies the provided models. Guided assembly combines reference models and novel evidence.",
      "baseCommand": [
        "taf-cufflinks",
        "cufflinks"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write all output files to this directory.\nValue: A writable result directory. A new relative child of the job directory keeps products together.\nIf omitted: Native behavior when absent: ./.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply out with --output-dir.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "num_threads",
          "label": "Num threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--num-threads"
          },
          "doc": "Purpose: Number of threads used during analysis.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-threads",
            "short": "-p"
          }
        },
        {
          "id": "seed",
          "label": "Seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--seed"
          },
          "doc": "Purpose: Value of random number generator seed.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 0.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 17 with --seed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "gtf",
          "label": "Gtf",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--GTF",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Quantitate against reference transcript annotations.\nValue: Reference annotation with transcript_id and gene_id on a matching assembly. Estimate the listed transcripts.\nIf omitted: Native behavior when absent: assemble supported models from aligned fragments.\nConditions: Selecting both reference switches makes the later one control assembly mode. Use one per task.\nExample: Supply reference.gtf with --GTF.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GTF",
            "short": "-G"
          }
        },
        {
          "id": "gtf_guide",
          "label": "Gtf guide",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--GTF-guide",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use reference transcript annotation to guide assembly.\nValue: Annotation on the same assembly. Guide assembly and retain the possibility of novel transcripts.\nIf omitted: Native behavior when absent: assemble without a guide.\nConditions: Guide mode admits new models. The reference-only switch selects a different mode.\nExample: Supply reference.gtf with --GTF-guide.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GTF-guide",
            "short": "-g"
          }
        },
        {
          "id": "mask_file",
          "label": "Mask file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--mask-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Ignore all alignment within transcripts in this file.\nValue: Annotation GTF for genomic features whose alignments should be excluded.\nIf omitted: Native behavior when absent: no annotation mask.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply mask.gtf with --mask-file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mask-file",
            "short": "-M"
          }
        },
        {
          "id": "frag_bias_correct",
          "label": "Frag bias correct",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--frag-bias-correct",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use bias correction - reference fasta required.\nValue: Matching reference genomic FASTA for fragment sequence bias estimation.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply genome.fa with --frag-bias-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-bias-correct",
            "short": "-b"
          }
        },
        {
          "id": "multi_read_correct",
          "label": "Multi read correct",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--multi-read-correct"
          },
          "doc": "Purpose: Use 'rescue method' for multi-reads (more accurate).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --multi-read-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multi-read-correct",
            "short": "-u"
          }
        },
        {
          "id": "library_type",
          "label": "Library type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--library-type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Library prep used for input reads.\nValue: One of ff-firststrand, ff-secondstrand, ff-unstranded, fr-firststrand, fr-secondstrand, fr-unstranded, transfrags. Match the orientation and strandedness of the prepared library.\nIf omitted: Native behavior when absent: fr-unstranded.\nConditions: transfrags is intended for transcript-model input. Choose the protocol corresponding to the library.\nExample: Supply fr-unstranded with --library-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-type"
          }
        },
        {
          "id": "library_norm_method",
          "label": "Library norm method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--library-norm-method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Method used to normalize library sizes.\nValue: Choose classic-fpkm.\nIf omitted: Native behavior when absent: classic-fpkm.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply classic-fpkm with --library-norm-method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-norm-method"
          }
        },
        {
          "id": "frag_len_mean",
          "label": "Frag len mean",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--frag-len-mean"
          },
          "doc": "Purpose: Average fragment length (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 200.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 200 with --frag-len-mean.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-mean",
            "short": "-m"
          }
        },
        {
          "id": "frag_len_std_dev",
          "label": "Frag len std dev",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--frag-len-std-dev"
          },
          "doc": "Purpose: Fragment length std deviation (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 80.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 80 with --frag-len-std-dev.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-std-dev",
            "short": "-s"
          }
        },
        {
          "id": "max_mle_iterations",
          "label": "Max mle iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--max-mle-iterations"
          },
          "doc": "Purpose: Maximum iterations allowed for MLE calculation.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 5000.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 5000 with --max-mle-iterations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-mle-iterations"
          }
        },
        {
          "id": "compatible_hits_norm",
          "label": "Compatible hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--compatible-hits-norm"
          },
          "doc": "Purpose: Count hits compatible with reference RNAs only.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Choose one denominator. In cufflinks the compatible-hit denominator requires reference-only mode.\nExample: Enable --compatible-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compatible-hits-norm"
          }
        },
        {
          "id": "total_hits_norm",
          "label": "Total hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--total-hits-norm"
          },
          "doc": "Purpose: Count all hits for normalization.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: TRUE.\nConditions: Choose one denominator for a run.\nExample: Enable --total-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--total-hits-norm"
          }
        },
        {
          "id": "num_frag_count_draws",
          "label": "Num frag count draws",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--num-frag-count-draws"
          },
          "doc": "Purpose: Number of fragment generation samples.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 100.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-frag-count-draws.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-frag-count-draws"
          }
        },
        {
          "id": "num_frag_assign_draws",
          "label": "Num frag assign draws",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--num-frag-assign-draws"
          },
          "doc": "Purpose: Number of fragment assignment samples per generation.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 50.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-frag-assign-draws.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-frag-assign-draws"
          }
        },
        {
          "id": "max_frag_multihits",
          "label": "Max frag multihits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--max-frag-multihits"
          },
          "doc": "Purpose: Maximum number of alignments allowed per fragment.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 10000000 in common.cpp, described as unlimited in the native help.\nConditions: The help describes the default as unlimited. The fixed common.cpp initializes the cutoff to 10000000.\nExample: Supply 2 with --max-frag-multihits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-frag-multihits"
          }
        },
        {
          "id": "no_effective_length_correction",
          "label": "No effective length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--no-effective-length-correction"
          },
          "doc": "Purpose: No effective length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-effective-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-effective-length-correction"
          }
        },
        {
          "id": "no_length_correction",
          "label": "No length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--no-length-correction"
          },
          "doc": "Purpose: No length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-length-correction"
          }
        },
        {
          "id": "upper_quartile_norm",
          "label": "Upper quartile norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--upper-quartile-norm"
          },
          "doc": "Purpose: Deprecated, use --library-norm-method.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Deprecated accepted spelling. Its case in cufflinks.cpp is empty. The advertised active method is classic-fpkm.\nExample: Enable --upper-quartile-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--upper-quartile-norm",
            "short": "-N"
          }
        },
        {
          "id": "label",
          "label": "Label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--label",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Assembled transcripts have this ID prefix.\nValue: A prefix for de novo transcript identifiers.\nIf omitted: Native behavior when absent: CUFF.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply TEST with --label.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label",
            "short": "-L"
          }
        },
        {
          "id": "min_isoform_fraction",
          "label": "Min isoform fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--min-isoform-fraction"
          },
          "doc": "Purpose: Suppress transcripts below this abundance level.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.10 for de novo or guided assembly, 0.0 when --GTF selects reference-only quantification.\nConditions: A fraction on the 0 to 1 scale. For cufflinks in reference-only mode the implicit cutoff becomes 0.\nExample: Supply 0.1 with --min-isoform-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-isoform-fraction",
            "short": "-F"
          }
        },
        {
          "id": "pre_mrna_fraction",
          "label": "Pre mrna fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--pre-mrna-fraction"
          },
          "doc": "Purpose: Suppress intra-intronic transcripts below this level.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.15.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.1 with --pre-mrna-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pre-mrna-fraction",
            "short": "-j"
          }
        },
        {
          "id": "max_intron_length",
          "label": "Max intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max-intron-length"
          },
          "doc": "Purpose: Ignore alignments with gaps longer than this.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 300000.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 300000 with --max-intron-length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-intron-length",
            "short": "-I"
          }
        },
        {
          "id": "junc_alpha",
          "label": "Junc alpha",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--junc-alpha"
          },
          "doc": "Purpose: Alpha for junction binomial test filter.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.001.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.001 with --junc-alpha.",
          "taffish:cli": {
            "origin": "local",
            "long": "--junc-alpha",
            "short": "-a"
          }
        },
        {
          "id": "small_anchor_fraction",
          "label": "Small anchor fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--small-anchor-fraction"
          },
          "doc": "Purpose: Percent read overhang taken as 'suspiciously small'.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 7/75 (approximately 0.0933) in common.cpp, displayed as 0.09 in the native help.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.1 with --small-anchor-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--small-anchor-fraction",
            "short": "-A"
          }
        },
        {
          "id": "min_frags_per_transfrag",
          "label": "Min frags per transfrag",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--min-frags-per-transfrag"
          },
          "doc": "Purpose: Minimum number of fragments needed for new transfrags.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 10.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --min-frags-per-transfrag.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-frags-per-transfrag"
          }
        },
        {
          "id": "overhang_tolerance",
          "label": "Overhang tolerance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--overhang-tolerance"
          },
          "doc": "Purpose: Number of terminal exon bp to tolerate in introns.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 8.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --overhang-tolerance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overhang-tolerance"
          }
        },
        {
          "id": "max_bundle_length",
          "label": "Max bundle length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--max-bundle-length"
          },
          "doc": "Purpose: Maximum genomic length allowed for a given bundle.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 3500000.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 3500000 with --max-bundle-length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-bundle-length"
          }
        },
        {
          "id": "max_bundle_frags",
          "label": "Max bundle frags",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--max-bundle-frags"
          },
          "doc": "Purpose: Maximum fragments allowed in a bundle before skipping.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: the binary help prints 500000, while v2.2.1 common.cpp initializes 1000000. Set a value explicitly when the exact threshold matters.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 500000 with --max-bundle-frags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-bundle-frags"
          }
        },
        {
          "id": "min_intron_length",
          "label": "Min intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--min-intron-length"
          },
          "doc": "Purpose: Minimum intron size allowed in genome.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 50.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 50 with --min-intron-length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-intron-length"
          }
        },
        {
          "id": "trim_3_avgcov_thresh",
          "label": "Trim 3 avgcov thresh",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--trim-3-avgcov-thresh"
          },
          "doc": "Purpose: Minimum avg coverage required to attempt 3' trimming.\nValue: A nonnegative average coverage (at most 9999999).\nIf omitted: Native behavior when absent: 10.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 10.0 with --trim-3-avgcov-thresh.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim-3-avgcov-thresh"
          }
        },
        {
          "id": "trim_3_dropoff_frac",
          "label": "Trim 3 dropoff frac",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--trim-3-dropoff-frac"
          },
          "doc": "Purpose: Fraction of avg coverage below which to trim 3' end.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.1 with --trim-3-dropoff-frac.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim-3-dropoff-frac"
          }
        },
        {
          "id": "max_multiread_fraction",
          "label": "Max multiread fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--max-multiread-fraction"
          },
          "doc": "Purpose: Maximum fraction of allowed multireads per transcript.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.75.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.1 with --max-multiread-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-multiread-fraction"
          }
        },
        {
          "id": "overlap_radius",
          "label": "Overlap radius",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--overlap-radius"
          },
          "doc": "Purpose: Maximum gap size to fill between transfrags (in bp).\nValue: A positive integer.\nIf omitted: Native behavior when absent: 50.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --overlap-radius.",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap-radius"
          }
        },
        {
          "id": "no_faux_reads",
          "label": "No faux reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--no-faux-reads"
          },
          "doc": "Purpose: Disable tiling by faux reads.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-faux-reads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-faux-reads"
          }
        },
        {
          "id": "three_overhang_tolerance",
          "label": "Three overhang tolerance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--3-overhang-tolerance"
          },
          "doc": "Purpose: Overhang allowed on 3' end when merging with reference.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 600.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --3-overhang-tolerance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--3-overhang-tolerance"
          }
        },
        {
          "id": "intron_overhang_tolerance",
          "label": "Intron overhang tolerance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--intron-overhang-tolerance"
          },
          "doc": "Purpose: Overhang allowed inside reference intron when merging.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 30.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --intron-overhang-tolerance.",
          "taffish:cli": {
            "origin": "local",
            "long": "--intron-overhang-tolerance"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Log-friendly verbose processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "quiet",
          "label": "Quiet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Log-friendly quiet processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "no_update_check",
          "label": "No update check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--no-update-check"
          },
          "doc": "Purpose: Do not contact server to check for update availability.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the executable uses its compiled update-check behavior.\nConditions: Local validation runs without network access.\nExample: Enable --no-update-check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-update-check"
          }
        },
        {
          "id": "alignment",
          "label": "Aligned fragments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a named alignment file.\nValue: A coordinate-sorted SAM or BAM file. Spliced alignments normally carry XS strand information.\nIf omitted: Required for assembly or single-file quantification.\nConditions: The native SAM reader could not open the literal '-' on a finite input stream.\nExample: a1.bam"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read transcripts.gtf for models and their transcript-level FPKM attributes. Read genes.fpkm_tracking and isoforms.fpkm_tracking for tracking_id, FPKM, bounds and status. skipped.gtf records skipped loci. In default mode these files go to the working directory.",
          "outputBinding": {
            "glob": [
              "transcripts.gtf",
              "*/transcripts.gtf",
              "skipped.gtf",
              "*/skipped.gtf",
              "*.fpkm_tracking",
              "*/*.fpkm_tracking"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Printed spellings excluded after checking the native parser: --raw-mapped-norm.",
          "Source-only, legacy or internal controls outside these public forms: --bias-mode, --no-5-extend, --no-collapse-cond-prob, --num-importance-samples, --output-bias-params, --output-fld, --tile-read-len, --tile-read-sep, --upper-quartile-normalization, --use-grad-ascent.",
          "Use named files. A finite SAM on stdin with '-' failed to open. Use one of --GTF and --GTF-guide; if both are written the last selector controls the native mode."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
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
                "input": "output_dir"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "seed"
              },
              {
                "input": "gtf"
              },
              {
                "input": "gtf_guide"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "label"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "pre_mrna_fraction"
              },
              {
                "input": "max_intron_length"
              },
              {
                "input": "junc_alpha"
              },
              {
                "input": "small_anchor_fraction"
              },
              {
                "input": "min_frags_per_transfrag"
              },
              {
                "input": "overhang_tolerance"
              },
              {
                "input": "max_bundle_length"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "min_intron_length"
              },
              {
                "input": "trim_3_avgcov_thresh"
              },
              {
                "input": "trim_3_dropoff_frac"
              },
              {
                "input": "max_multiread_fraction"
              },
              {
                "input": "overlap_radius"
              },
              {
                "input": "no_faux_reads"
              },
              {
                "input": "three_overhang_tolerance"
              },
              {
                "input": "intron_overhang_tolerance"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_update_check"
              },
              {
                "input": "alignment"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "min-num_threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_threads"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_threads"
              }
            }
          },
          {
            "key": "min-seed",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "seed"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "seed"
              }
            }
          },
          {
            "key": "known-library_type",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "transfrags"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_type"
              }
            }
          },
          {
            "key": "known-library_norm_method",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "library_norm_method"
              },
              "value": "classic-fpkm"
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_norm_method"
              }
            }
          },
          {
            "key": "min-frag_len_mean",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_mean"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_mean"
              }
            }
          },
          {
            "key": "min-frag_len_std_dev",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_std_dev"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_std_dev"
              }
            }
          },
          {
            "key": "min-max_mle_iterations",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_mle_iterations"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_mle_iterations"
              }
            }
          },
          {
            "key": "min-num_frag_count_draws",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_frag_count_draws"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_frag_count_draws"
              }
            }
          },
          {
            "key": "min-num_frag_assign_draws",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_frag_assign_draws"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_frag_assign_draws"
              }
            }
          },
          {
            "key": "min-max_frag_multihits",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_frag_multihits"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_frag_multihits"
              }
            }
          },
          {
            "key": "range-min_isoform_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_isoform_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_isoform_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_isoform_fraction"
              }
            }
          },
          {
            "key": "range-pre_mrna_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "pre_mrna_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "pre_mrna_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pre_mrna_fraction"
              }
            }
          },
          {
            "key": "min-max_intron_length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_intron_length"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_intron_length"
              }
            }
          },
          {
            "key": "range-junc_alpha",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "junc_alpha"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "junc_alpha"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "junc_alpha"
              }
            }
          },
          {
            "key": "range-small_anchor_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "small_anchor_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "small_anchor_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "small_anchor_fraction"
              }
            }
          },
          {
            "key": "min-min_frags_per_transfrag",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_frags_per_transfrag"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_frags_per_transfrag"
              }
            }
          },
          {
            "key": "min-overhang_tolerance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "overhang_tolerance"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "overhang_tolerance"
              }
            }
          },
          {
            "key": "min-max_bundle_length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_bundle_length"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_bundle_length"
              }
            }
          },
          {
            "key": "min-max_bundle_frags",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_bundle_frags"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_bundle_frags"
              }
            }
          },
          {
            "key": "min-min_intron_length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_intron_length"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_intron_length"
              }
            }
          },
          {
            "key": "coverage-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "trim_3_avgcov_thresh"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "trim_3_avgcov_thresh"
                  },
                  "value": 9999999
                }
              ]
            },
            "doc": "Range accepted by this version's parser.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_3_avgcov_thresh"
              }
            }
          },
          {
            "key": "range-trim_3_dropoff_frac",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "trim_3_dropoff_frac"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "trim_3_dropoff_frac"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_3_dropoff_frac"
              }
            }
          },
          {
            "key": "range-max_multiread_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "max_multiread_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "max_multiread_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_multiread_fraction"
              }
            }
          },
          {
            "key": "min-overlap_radius",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "overlap_radius"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "overlap_radius"
              }
            }
          },
          {
            "key": "min-three_overhang_tolerance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "three_overhang_tolerance"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "three_overhang_tolerance"
              }
            }
          },
          {
            "key": "min-intron_overhang_tolerance",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "intron_overhang_tolerance"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "intron_overhang_tolerance"
              }
            }
          },
          {
            "key": "mass-denominator",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "total_hits_norm"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "total_hits_norm"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Select only one fragment-count denominator.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "compatible_hits_norm"
              },
              "value": true
            }
          },
          {
            "key": "compatible-reference",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "gtf"
              }
            },
            "doc": "Reference-compatible normalization requires reference-only mode.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "compatible_hits_norm"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "assemble",
            "label": "Assemble from alignments",
            "doc": "Read the new transcript models in assembly/transcripts.gtf and abundance tracking files.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "min_frags_per_transfrag"
              },
              {
                "input": "alignment"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "seed"
              },
              {
                "input": "gtf"
              },
              {
                "input": "gtf_guide"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "label"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "pre_mrna_fraction"
              },
              {
                "input": "max_intron_length"
              },
              {
                "input": "junc_alpha"
              },
              {
                "input": "small_anchor_fraction"
              },
              {
                "input": "overhang_tolerance"
              },
              {
                "input": "max_bundle_length"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "min_intron_length"
              },
              {
                "input": "trim_3_avgcov_thresh"
              },
              {
                "input": "trim_3_dropoff_frac"
              },
              {
                "input": "max_multiread_fraction"
              },
              {
                "input": "overlap_radius"
              },
              {
                "input": "no_faux_reads"
              },
              {
                "input": "three_overhang_tolerance"
              },
              {
                "input": "intron_overhang_tolerance"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the new transcript models in assembly/transcripts.gtf and abundance tracking files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "assembly"
                  },
                  {
                    "ref": {
                      "input": "min_frags_per_transfrag"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assemble",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "alignment"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/assembly-files"
            ]
          },
          {
            "key": "reference-only",
            "label": "Quantify only reference models",
            "doc": "Supply the matching GTF and BAM. Look up each reference gene in reference/genes.fpkm_tracking.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "gtf"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "gtf_guide"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "label"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "pre_mrna_fraction"
              },
              {
                "input": "max_intron_length"
              },
              {
                "input": "junc_alpha"
              },
              {
                "input": "small_anchor_fraction"
              },
              {
                "input": "min_frags_per_transfrag"
              },
              {
                "input": "overhang_tolerance"
              },
              {
                "input": "max_bundle_length"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "min_intron_length"
              },
              {
                "input": "trim_3_avgcov_thresh"
              },
              {
                "input": "trim_3_dropoff_frac"
              },
              {
                "input": "max_multiread_fraction"
              },
              {
                "input": "overlap_radius"
              },
              {
                "input": "no_faux_reads"
              },
              {
                "input": "three_overhang_tolerance"
              },
              {
                "input": "intron_overhang_tolerance"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "gtf"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the matching GTF and BAM. Look up each reference gene in reference/genes.fpkm_tracking.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "reference"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference-only",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/assembly-reference"
            ]
          },
          {
            "key": "guide",
            "label": "Guide assembly with a GTF",
            "doc": "Retain novel evidence and attach reference identifiers to compatible models. Read guided/transcripts.gtf.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "gtf_guide"
              },
              {
                "input": "label"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "seed"
              },
              {
                "input": "gtf"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "pre_mrna_fraction"
              },
              {
                "input": "max_intron_length"
              },
              {
                "input": "junc_alpha"
              },
              {
                "input": "small_anchor_fraction"
              },
              {
                "input": "min_frags_per_transfrag"
              },
              {
                "input": "overhang_tolerance"
              },
              {
                "input": "max_bundle_length"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "min_intron_length"
              },
              {
                "input": "trim_3_avgcov_thresh"
              },
              {
                "input": "trim_3_dropoff_frac"
              },
              {
                "input": "max_multiread_fraction"
              },
              {
                "input": "overlap_radius"
              },
              {
                "input": "no_faux_reads"
              },
              {
                "input": "three_overhang_tolerance"
              },
              {
                "input": "intron_overhang_tolerance"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "gtf_guide"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retain novel evidence and attach reference identifiers to compatible models. Read guided/transcripts.gtf.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtf_guide"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "label"
                    },
                    "value": "TEST"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "guided"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-guide",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtf_guide"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/assembly-guided"
            ]
          },
          {
            "key": "compatible",
            "label": "Use reference-compatible fragments",
            "doc": "Use compatible fragments as the reference-only normalization denominator. Read out/genes.fpkm_tracking.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "gtf"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "seed"
              },
              {
                "input": "gtf_guide"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "label"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "pre_mrna_fraction"
              },
              {
                "input": "max_intron_length"
              },
              {
                "input": "junc_alpha"
              },
              {
                "input": "small_anchor_fraction"
              },
              {
                "input": "min_frags_per_transfrag"
              },
              {
                "input": "overhang_tolerance"
              },
              {
                "input": "max_bundle_length"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "min_intron_length"
              },
              {
                "input": "trim_3_avgcov_thresh"
              },
              {
                "input": "trim_3_dropoff_frac"
              },
              {
                "input": "max_multiread_fraction"
              },
              {
                "input": "overlap_radius"
              },
              {
                "input": "no_faux_reads"
              },
              {
                "input": "three_overhang_tolerance"
              },
              {
                "input": "intron_overhang_tolerance"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "gtf"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible fragments as the reference-only normalization denominator. Read out/genes.fpkm_tracking.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "compatible_hits_norm"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compatible",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gtf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/ref-compat"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-cufflinks"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read transcripts.gtf for models and their transcript-level FPKM attributes. Read genes.fpkm_tracking and isoforms.fpkm_tracking for tracking_id, FPKM, bounds and status. skipped.gtf records skipped loci. In default mode these files go to the working directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Use a coordinate-sorted SAM or BAM on the same genome as any GTF. Spliced alignments normally carry XS strand tags. De novo assembly estimates supported transcripts. Reference-only mode quantifies the provided models. Guided assembly combines reference models and novel evidence."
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
      "id": "#cuffcompare",
      "class": "CommandLineTool",
      "label": "Compare transcript annotations",
      "doc": "Compare one or more query annotations, optionally against a reference. The reference annotations determine which sensitivity and specificity statistics are defined. Supply either positional query files or a file listing paths.",
      "baseCommand": [
        "taf-cufflinks",
        "cuffcompare"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the native comparison usage screen on stderr and exit with status 1.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: process the submitted annotations.\nConditions: Applies to the submitted query annotations.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "out_prefix",
          "label": "Out prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the filename prefix for the comparison report and combined models.\nValue: One literal prefix without path separators, or a writable output prefix for -o.\nIf omitted: Native behavior when absent: cuffcmp.\nConditions: Applies to the submitted query annotations.\nExample: Supply compare with -o.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "input_list",
          "label": "Input list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read query annotation filenames, one per line, in place of positional query files.\nValue: A readable file in the indicated format.\nIf omitted: Native behavior when absent: read positional GTF files.\nConditions: Files named in the text must be available to the job at its listed paths.\nExample: Supply assemblies.txt with -i.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "reference",
          "label": "Reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare input models to the supplied reference transcript GTF or GFF.\nValue: A readable file in the indicated format.\nIf omitted: Native behavior when absent: classify the query set without reference accuracy statistics.\nConditions: Applies to the submitted query annotations.\nExample: Supply reference.gtf with -r.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "overlap_reference",
          "label": "Overlap reference",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-R"
          },
          "doc": "Purpose: Restrict the reference denominator to models overlapping the query when computing sensitivity.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: count the full reference.\nConditions: Supply a reference to use this comparison.\nExample: Enable -R.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "overlap_query",
          "label": "Overlap query",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-Q"
          },
          "doc": "Purpose: Discard novel query loci for the overlapping-query specificity comparison.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: count all query loci.\nConditions: Supply a reference to use this comparison.\nExample: Enable -Q.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "discard_single_exon",
          "label": "Discard single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-M"
          },
          "doc": "Purpose: Remove single-exon reference and query transcripts before comparison.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: retain single-exon models.\nConditions: Applies to the submitted query annotations.\nExample: Enable -M.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          }
        },
        {
          "id": "discard_single_ref",
          "label": "Discard single ref",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-N"
          },
          "doc": "Purpose: Remove single-exon reference transcripts before comparison.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: retain single-exon reference models.\nConditions: Applies to the submitted query annotations.\nExample: Enable -N.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "genome",
          "label": "Genome",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read genomic sequences to inspect splice sites and lower-case repeat masking.\nValue: A readable file in the indicated format.\nIf omitted: Native behavior when absent: evaluate annotation coordinates alone.\nConditions: Select the separate reference directory field for per-contig FASTAs. Generated FASTA indexes may require write access.\nExample: Supply genome.fa with -s.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "genome_dir",
          "label": "Per-contig FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one genomic FASTA per contig as the sequence reference.\nValue: Select a readable directory. For a sequence named toy in the models, place toy.fa inside. Keep meaningful upper- and lowercase bases.\nIf omitted: The multi-FASTA field can supply the whole genome, or the operation can run without a sequence reference.\nConditions: Choose one sequence reference representation. Each selected directory member must be visible to the runner. Match contig identifiers to the GTF.\nExample: Select contigs containing toy.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "terminal_distance",
          "label": "Terminal distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-e"
          },
          "doc": "Purpose: Set maximum terminal exon-end displacement in bases for the exon accuracy calculation.\nValue: A distance in bases (integer).\nIf omitted: Native behavior when absent: 100.\nConditions: Applies to the submitted query annotations.\nExample: Supply 25 with -e.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "tss_distance",
          "label": "Tss distance",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the distance in bases used to group transcript starts.\nValue: A distance in bases (integer).\nIf omitted: Native behavior when absent: 100.\nConditions: Applies to the submitted query annotations.\nExample: Supply 40 with -d.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "consensus_prefix",
          "label": "Consensus prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the transcript ID prefix in the combined GTF.\nValue: One literal prefix without path separators, or a writable output prefix for -o.\nIf omitted: Native behavior when absent: TCONS.\nConditions: Applies to the submitted query annotations.\nExample: Supply MATCH with -p.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "include_contained",
          "label": "Include contained",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-C"
          },
          "doc": "Purpose: Include contained transcripts in the consensus GTF.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: omit contained transcripts from the consensus output.\nConditions: Applies to the submitted query annotations.\nExample: Enable -C.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "keep_shared_start",
          "label": "Keep shared start",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-F"
          },
          "doc": "Purpose: Keep intron-redundant transfrags which share a 5-prime end and differ at their 3-prime ends.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: apply the normal redundancy filter.\nConditions: Applies to the submitted query annotations.\nExample: Enable -F.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "generic_gff",
          "label": "Generic gff",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-G"
          },
          "doc": "Purpose: Read generic GFF input and retain intron-redundant models.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: apply Cufflinks GTF conventions.\nConditions: Applies to the submitted query annotations.\nExample: Enable -G.",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "skip_maps",
          "label": "Skip maps",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-T"
          },
          "doc": "Purpose: Suppress the per-input tmap and refmap files.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: write per-input maps when applicable.\nConditions: Per-input maps are normally written next to the input GTF. Enable this switch when those directories are read-only.\nExample: Enable -T.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-V"
          },
          "doc": "Purpose: Show GFF parsing warnings and processing details.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: use the standard diagnostic level.\nConditions: Applies to the submitted query annotations.\nExample: Enable -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "queries",
          "label": "Query annotations",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Compare query transcript models in the listed order.\nValue: One or more GTF files. Generic GFF needs the corresponding parser flag.\nIf omitted: Supply -i to read a list instead.\nConditions: Use -T if input directories are read-only, or use provisioned writable sidecars with -i.\nExample: assembled-A.gtf and assembled-B.gtf"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read PREFIX.stats for dataset-specific Sn and Sp at each feature level. PREFIX.tracking and PREFIX.loci link query models across files. PREFIX.combined.gtf contains consensus models. Per-query tmap and refmap files normally appear alongside the query annotations. -T suppresses them.",
          "outputBinding": {
            "glob": [
              "*.stats",
              "*/*.stats",
              "*.tracking",
              "*/*.tracking",
              "*.loci",
              "*/*.loci",
              "*.combined.gtf",
              "*/*.combined.gtf",
              "*.tmap",
              "*/*.tmap",
              "*.refmap",
              "*/*.refmap"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Undocumented GArgs switches -X, -D, -S, -K, -L and -n are outside these public task forms. Use -T for staged positional query files in read-only input directories. Provide named sidecar files for list-based runs."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Reference as a per-contig directory. Supply a directory containing toy.fa and a reference GTF, then compare repeat-query.gtf. Read dircmp.tracking. For the novel transcript the 81 lowercase bases out of 160 spliced bases yield the repeat class r; the 80-base control gives u."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/compare-directory"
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
                "input": "out_prefix"
              },
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "genome_dir"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "skip_maps"
              },
              {
                "input": "verbose"
              },
              {
                "input": "queries"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "separate-input_list-queries",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "queries"
                }
              }
            },
            "doc": "Choose a text list or direct query files. Combining the two can silently omit inputs.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "input_list"
              }
            }
          },
          {
            "key": "one-genome-source",
            "severity": "error",
            "when": {
              "op": "defined",
              "ref": {
                "input": "genome_dir"
              }
            },
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "genome"
                }
              }
            },
            "doc": "Select either the single genomic FASTA or the per-contig directory. Both fields bind the same native switch.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/compare-directory"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native comparison options",
            "doc": "Use -h to print the native comparison help on stderr. The program exits with status 1.",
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
                "doc": "Use -h to print the native comparison help on stderr. The program exits with status 1.",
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
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-04/runs/compare-help"
            ]
          },
          {
            "key": "one",
            "label": "Summarize one assembly",
            "doc": "Use a staged GTF and -T. Read single.stats and single.combined.gtf.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "skip_maps"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "queries"
              },
              {
                "input": "help"
              },
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              },
              {
                "input": "genome_dir"
              }
            ],
            "common": [
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a staged GTF and -T. Read single.stats and single.combined.gtf.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "skip_maps"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "single"
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "assembled-A.gtf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-one",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "queries"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "queries"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/compare-one"
            ]
          },
          {
            "key": "reference",
            "label": "Compare two staged queries to reference",
            "doc": "Read per-dataset transcript and exon Sn/Sp in compare.stats, then inspect matching intron chains in compare.tracking.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "skip_maps"
              },
              {
                "input": "reference"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "queries"
              },
              {
                "input": "help"
              },
              {
                "input": "input_list"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              },
              {
                "input": "genome_dir"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read per-dataset transcript and exon Sn/Sp in compare.stats, then inspect matching intron chains in compare.tracking.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "skip_maps"
                    },
                    "value": true
                  },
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
                      "input": "consensus_prefix"
                    },
                    "value": "MATCH"
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "compare"
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "assembled-A.gtf"
                      },
                      {
                        "class": "File",
                        "location": "assembled-B.gtf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "queries"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/compare-reference"
            ]
          },
          {
            "key": "list",
            "label": "Read GTF paths from a list",
            "doc": "Provision assembled-A.gtf and assembled-B.gtf next to the executing job. Supply assemblies.txt. Read listed.stats and listed.tracking.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              },
              {
                "input": "skip_maps"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "help"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              },
              {
                "input": "queries"
              },
              {
                "input": "genome_dir"
              }
            ],
            "common": [
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision assembled-A.gtf and assembled-B.gtf next to the executing job. Supply assemblies.txt. Read listed.stats and listed.tracking.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  },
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
                      "input": "skip_maps"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "listed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_list"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/compare-list"
            ]
          },
          {
            "key": "filter",
            "label": "Compare overlapping multi-exon models",
            "doc": "Restrict reference and query denominators and drop single-exon transcripts. Read filter.stats with those filters in mind.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "reference"
              },
              {
                "input": "skip_maps"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "queries"
              },
              {
                "input": "help"
              },
              {
                "input": "input_list"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              },
              {
                "input": "genome_dir"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Restrict reference and query denominators and drop single-exon transcripts. Read filter.stats with those filters in mind.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "overlap_reference"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overlap_query"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "discard_single_exon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "terminal_distance"
                    },
                    "value": 25
                  },
                  {
                    "ref": {
                      "input": "tss_distance"
                    },
                    "value": 40
                  },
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
                      "input": "skip_maps"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "filter"
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "assembled-A.gtf"
                      },
                      {
                        "class": "File",
                        "location": "assembled-B.gtf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-filter",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "queries"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/compare-filter"
            ]
          },
          {
            "key": "genome",
            "label": "Add genomic sequence context",
            "doc": "Select matching genome FASTA and a reference GTF. The FASTA reader can attempt to index the sequence near its input. Read genome.stats.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "skip_maps"
              },
              {
                "input": "genome"
              },
              {
                "input": "reference"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "queries"
              },
              {
                "input": "help"
              },
              {
                "input": "input_list"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "queries"
              },
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select matching genome FASTA and a reference GTF. The FASTA reader can attempt to index the sequence near its input. Read genome.stats.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "skip_maps"
                    },
                    "value": true
                  },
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
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "assembled-A.gtf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-genome",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "queries"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "queries"
                          },
                          "min": 1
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/compare-genome"
            ]
          },
          {
            "key": "per-input-maps",
            "label": "Inspect query-to-reference matches",
            "doc": "Provision the two list members in a writable execution directory. Read the per-query .tmap class_code and .refmap plus compare.stats.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "help"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "genome"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "skip_maps"
              },
              {
                "input": "verbose"
              },
              {
                "input": "queries"
              },
              {
                "input": "genome_dir"
              }
            ],
            "common": [
              {
                "input": "input_list"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision the two list members in a writable execution directory. Read the per-query .tmap class_code and .refmap plus compare.stats.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  },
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
                      "input": "out_prefix"
                    },
                    "value": "compare"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-per-input-maps",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input_list"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/compare-map-sidecars"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-cuffcompare"
            ]
          },
          {
            "key": "contig-directory",
            "label": "Use genomic FASTA files arranged by contig",
            "doc": "Supply a directory containing toy.fa and a reference GTF, then compare repeat-query.gtf. Read dircmp.tracking. For the novel transcript the 81 lowercase bases out of 160 spliced bases yield the repeat class r; the 80-base control gives u.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "skip_maps"
              },
              {
                "input": "reference"
              },
              {
                "input": "genome_dir"
              },
              {
                "input": "out_prefix"
              },
              {
                "input": "queries"
              },
              {
                "input": "help"
              },
              {
                "input": "input_list"
              },
              {
                "input": "overlap_reference"
              },
              {
                "input": "overlap_query"
              },
              {
                "input": "discard_single_exon"
              },
              {
                "input": "discard_single_ref"
              },
              {
                "input": "terminal_distance"
              },
              {
                "input": "tss_distance"
              },
              {
                "input": "consensus_prefix"
              },
              {
                "input": "include_contained"
              },
              {
                "input": "keep_shared_start"
              },
              {
                "input": "generic_gff"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "genome_dir"
              },
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a directory containing toy.fa and a reference GTF, then compare repeat-query.gtf. Read dircmp.tracking. For the novel transcript the 81 lowercase bases out of 160 spliced bases yield the repeat class r; the 80-base control gives u.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "skip_maps"
                    },
                    "value": true
                  },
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
                      "input": "genome_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "contigs"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_prefix"
                    },
                    "value": "dircmp"
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "repeat-query.gtf"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contig-directory",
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
                        "input": "genome_dir"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "queries"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Select the genomic reference directory and analysis inputs for this directory-based call.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/compare-directory"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/compare-directory"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read PREFIX.stats for dataset-specific Sn and Sp at each feature level. PREFIX.tracking and PREFIX.loci link query models across files. PREFIX.combined.gtf contains consensus models. Per-query tmap and refmap files normally appear alongside the query annotations. -T suppresses them.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Compare one or more query annotations, optionally against a reference. The reference annotations determine which sensitivity and specificity statistics are defined. Supply either positional query files or a file listing paths."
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
      "id": "#cuffmerge",
      "class": "CommandLineTool",
      "label": "Merge an assembly list",
      "doc": "Supply a text list of accessible assembled GTF paths, one per line. Use a fresh writable result directory. Read the consolidated exon models in merged.gtf and the recorded tool calls in logs/run.log. A reference GTF can supply transcript matches and class codes; an optional genome FASTA or per-contig directory provides sequence. This release patches and runs the Python 3 merge script. Offline update-check warnings can accompany a successful result.",
      "baseCommand": [
        "taf-cufflinks",
        "cuffmerge"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write merge outputs and diagnostic logs under this directory.\nValue: A writable result directory. A new relative child of the job directory keeps products together.\nIf omitted: Native behavior when absent: ./merged_asm.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply out with --output-dir.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "ref_gtf",
          "label": "Ref gtf",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--ref-gtf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use reference transcript annotation to carry identifiers into the merged assembly.\nValue: Matching reference annotation used during merging and identifier assignment.\nIf omitted: Native behavior when absent: no reference annotation.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply reference.gtf with --ref-gtf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref-gtf",
            "short": "-g"
          }
        },
        {
          "id": "ref_sequence",
          "label": "Ref sequence",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--ref-sequence",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide matching genomic sequences for reference-aware merging.\nValue: Genomic FASTA sharing contig names with the input annotations.\nIf omitted: Native behavior when absent: no genomic sequence.\nConditions: For per-contig FASTAs, select the separate reference directory field.\nExample: Supply genome.fa with --ref-sequence.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref-sequence",
            "short": "-s"
          }
        },
        {
          "id": "ref_sequence_dir",
          "label": "Per-contig FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--ref-sequence",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one genomic FASTA per contig as the sequence reference.\nValue: Select a readable directory. For a sequence named toy in the models, place toy.fa inside. Keep meaningful upper- and lowercase bases.\nIf omitted: The multi-FASTA field can supply the whole genome, or the operation can run without a sequence reference.\nConditions: Choose one sequence reference representation. Each selected directory member must be visible to the runner. Match contig identifiers to the GTF.\nExample: Select contigs containing toy.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ref-sequence",
            "short": "-s"
          }
        },
        {
          "id": "min_isoform_fraction",
          "label": "Min isoform fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--min-isoform-fraction"
          },
          "doc": "Purpose: Set the isoform fraction cutoff for the internal assembly.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.05.\nConditions: Interpreted as a fraction on the 0 to 1 scale.\nExample: Supply 0.1 with --min-isoform-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-isoform-fraction",
            "short": "-F"
          }
        },
        {
          "id": "num_threads",
          "label": "Num threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--num-threads"
          },
          "doc": "Purpose: Set the number of threads passed to internal Cufflinks commands.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-threads",
            "short": "-p"
          }
        },
        {
          "id": "keep_tmp",
          "label": "Keep tmp",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--keep-tmp"
          },
          "doc": "Purpose: Keep intermediate models and the component assembly tracking tables for inspection.\nValue: A switch without an argument.\nIf omitted: The completed merge removes its working files and retains merged.gtf and logs/run.log.\nConditions: Use a fresh output directory with space for the intermediate alignment, model and tracking files.\nExample: Enable --keep-tmp and inspect guided-merge/transcripts.gtf alongside guided-merge/merged.gtf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-tmp"
          }
        },
        {
          "id": "help",
          "label": "Help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the native merge help on stderr and exit with status 2.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: process the assembly list.\nConditions: Use alone after the explicit cuffmerge executable.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--version"
          },
          "doc": "Purpose: Print merge_cuff_asms v1.0.0 on stdout and exit.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: process the assembly list.\nConditions: Use alone after the explicit cuffmerge executable.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "assemblies",
          "label": "Assembly list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Name the Cufflinks assembly files to merge.\nValue: Text file with a GTF path per line, normally two or more.\nIf omitted: Required when merging models.\nConditions: The list does not stage its members. Match contig names and provide the files in the execution environment.\nExample: assemblies.txt"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "OUTPUT_DIR/merged.gtf contains one row per exon. Count distinct transcript_id values for transcripts and gene_id values for loci. Review nearest_ref and class_code when a reference was supplied. OUTPUT_DIR/logs/run.log records the stages. With --keep-tmp the final job also retains transcripts.gtf, genes.fpkm_tracking, isoforms.fpkm_tracking, skipped.gtf and internal temporary files.",
          "outputBinding": {
            "glob": [
              "merged.gtf",
              "*/merged.gtf",
              "logs/run.log",
              "*/logs/run.log",
              "*/*/logs/run.log",
              "*/transcripts.gtf",
              "*/*.fpkm_tracking",
              "*/skipped.gtf"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The list does not stage its referenced GTF files. Provision them at the listed container-visible paths. Legacy -M and -q parse an argument but the packaged script assigns them no action."
        ],
        "missingOutputs": [
          "Expose the merged GTF, run log and named first-level intermediate files. Internal tmp files, a FASTA index written beside a writable reference, and output directories outside the job require separate inspection."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Tagged help, package conversion patch and packaged script."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/packaged-cuffmerge/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Plain, reference-assisted, default-directory and fraction-selected merges. GTF exon coordinates, locus/transcript counts and reference classes read back. Missing list member tested with native status and stderr."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Per-contig reference directory and matched reference annotation. Final merged GTF and reference annotations read back."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/result.json"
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
                "input": "output_dir"
              },
              {
                "input": "ref_gtf"
              },
              {
                "input": "ref_sequence"
              },
              {
                "input": "ref_sequence_dir"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "keep_tmp"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "assemblies"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "range-min_isoform_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_isoform_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_isoform_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_isoform_fraction"
              }
            }
          },
          {
            "key": "one-genome-source",
            "severity": "error",
            "when": {
              "op": "defined",
              "ref": {
                "input": "ref_sequence_dir"
              }
            },
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "ref_sequence"
                }
              }
            },
            "doc": "Select either the single genomic FASTA or the per-contig directory. Both fields bind the same native switch.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/merge-directory"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "merge",
            "label": "Merge a list of assemblies",
            "doc": "Make each GTF in assemblies.txt accessible and read merged/merged.gtf after the run. The synthetic sample yields four transcript IDs at two loci. Its eight exon lines describe these four models.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output_dir"
              },
              {
                "input": "assemblies"
              },
              {
                "input": "ref_gtf"
              },
              {
                "input": "ref_sequence"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "keep_tmp"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "ref_sequence_dir"
              }
            ],
            "common": [
              {
                "input": "assemblies"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make each GTF in assemblies.txt accessible and read merged/merged.gtf after the run. The synthetic sample yields four transcript IDs at two loci. Its eight exon lines describe these four models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "merged"
                  },
                  {
                    "ref": {
                      "input": "assemblies"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  }
                ]
              },
              {
                "key": "default-location",
                "doc": "Supply only the assembly list and its accessible GTF files. The script writes merged_asm/merged.gtf and merged_asm/logs/run.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assemblies"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  }
                ]
              },
              {
                "key": "fraction",
                "doc": "Filter by isoform fraction 0.6 with two threads. Read the actual -F and -p values in filtered/logs/run.log and count distinct transcript IDs in filtered/merged.gtf. These two fixture loci still contain four models in total.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "assemblies"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "filtered"
                  },
                  {
                    "ref": {
                      "input": "min_isoform_fraction"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "num_threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "assemblies"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-simple",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/merge-default",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/merge-filter"
            ]
          },
          {
            "key": "reference",
            "label": "Merge assemblies with a reference annotation and genome",
            "doc": "Provide reference.gtf, genome.fa and the assembly list. Read guided-merge/merged.gtf: two synthetic models match the annotated intron chains (=) and two overlap (o). With --keep-tmp, guided-merge/transcripts.gtf and its tracking tables remain available for comparison.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref_gtf"
              },
              {
                "input": "ref_sequence"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "keep_tmp"
              },
              {
                "input": "assemblies"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "ref_sequence_dir"
              }
            ],
            "common": [
              {
                "input": "ref_gtf"
              },
              {
                "input": "assemblies"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide reference.gtf, genome.fa and the assembly list. Read guided-merge/merged.gtf: two synthetic models match the annotated intron chains (=) and two overlap (o). With --keep-tmp, guided-merge/transcripts.gtf and its tracking tables remain available for comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "ref_sequence"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "guided-merge"
                  },
                  {
                    "ref": {
                      "input": "keep_tmp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "assemblies"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ref_gtf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assemblies"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-reference"
            ]
          },
          {
            "key": "version",
            "label": "Read the native merge script version",
            "doc": "Read the internal script identifier from stdout. This query exits zero.",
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
                "doc": "Read the internal script identifier from stdout. This query exits zero.",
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
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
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
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-version"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-version"
            ]
          },
          {
            "key": "help",
            "label": "Read native merge help",
            "doc": "Read the native help on stderr. This documented switch exits 2.",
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
                "doc": "Read the native help on stderr. This documented switch exits 2.",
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
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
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
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/cuffmerge/help"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/cuffmerge/help"
            ]
          },
          {
            "key": "contig-directory",
            "label": "Merge with a per-contig reference directory",
            "doc": "Select the contigs directory containing toy.fa, the reference GTF and the list of assemblies. Read merge-dir/merged.gtf for transcript_id, nearest_ref and class_code, and merge-dir/logs/run.log for the sequence reference passed to the final comparison.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ref_gtf"
              },
              {
                "input": "ref_sequence_dir"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "keep_tmp"
              },
              {
                "input": "assemblies"
              },
              {
                "input": "min_isoform_fraction"
              },
              {
                "input": "num_threads"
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
                "input": "ref_gtf"
              },
              {
                "input": "ref_sequence_dir"
              },
              {
                "input": "assemblies"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the contigs directory containing toy.fa, the reference GTF and the list of assemblies. Read merge-dir/merged.gtf for transcript_id, nearest_ref and class_code, and merge-dir/logs/run.log for the sequence reference passed to the final comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ref_gtf"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "ref_sequence_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "contigs"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "merge-dir"
                  },
                  {
                    "ref": {
                      "input": "keep_tmp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "assemblies"
                    },
                    "value": {
                      "class": "File",
                      "location": "assemblies.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contig-directory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ref_gtf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ref_sequence_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assemblies"
                      }
                    }
                  ]
                },
                "doc": "Select the genomic reference directory and analysis inputs for this directory-based call.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/merge-directory"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-directory-01/runs/merge-directory"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "OUTPUT_DIR/merged.gtf contains one row per exon. Count distinct transcript_id values for transcripts and gene_id values for loci. Review nearest_ref and class_code when a reference was supplied. OUTPUT_DIR/logs/run.log records the stages. With --keep-tmp the final job also retains transcripts.gtf, genes.fpkm_tracking, isoforms.fpkm_tracking, skipped.gtf and internal temporary files.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-simple/products/merged/merged.gtf",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/merge-reference/products/guided-merge/logs/run.log"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Supply a text list of accessible assembled GTF paths, one per line. Use a fresh writable result directory. Read the consolidated exon models in merged.gtf and the recorded tool calls in logs/run.log. A reference GTF can supply transcript matches and class codes; an optional genome FASTA or per-contig directory provides sequence. This release patches and runs the Python 3 merge script. Offline update-check warnings can accompany a successful result."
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
      "id": "#cuffquant",
      "class": "CommandLineTool",
      "label": "Quantify one library or replicate group",
      "doc": "Quantify against a fixed transcript GTF with one alignment operand. The binary reads the first positional word after the reference. It can split that word at commas and inspect multiple replicates. Additional positional words can be silently ignored. The printed cuffdiff synopsis is misleading.",
      "baseCommand": [
        "taf-cufflinks",
        "cuffquant"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write all output files to this directory.\nValue: A writable result directory. A new relative child of the job directory keeps products together.\nIf omitted: Native behavior when absent: ./.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply out with --output-dir.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "mask_file",
          "label": "Mask file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--mask-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Ignore all alignment within transcripts in this file.\nValue: Annotation GTF for genomic features whose alignments should be excluded.\nIf omitted: Native behavior when absent: no annotation mask.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply mask.gtf with --mask-file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mask-file",
            "short": "-M"
          }
        },
        {
          "id": "frag_bias_correct",
          "label": "Frag bias correct",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--frag-bias-correct",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use bias correction - reference fasta required.\nValue: Matching reference genomic FASTA for fragment sequence bias estimation.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply genome.fa with --frag-bias-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-bias-correct",
            "short": "-b"
          }
        },
        {
          "id": "multi_read_correct",
          "label": "Multi read correct",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--multi-read-correct"
          },
          "doc": "Purpose: Use 'rescue method' for multi-reads.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --multi-read-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multi-read-correct",
            "short": "-u"
          }
        },
        {
          "id": "num_threads",
          "label": "Num threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--num-threads"
          },
          "doc": "Purpose: Number of threads used during quantification.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-threads",
            "short": "-p"
          }
        },
        {
          "id": "library_type",
          "label": "Library type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--library-type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Library prep used for input reads.\nValue: One of ff-firststrand, ff-secondstrand, ff-unstranded, fr-firststrand, fr-secondstrand, fr-unstranded, transfrags. Match the orientation and strandedness of the prepared library.\nIf omitted: Native behavior when absent: fr-unstranded.\nConditions: transfrags is intended for transcript-model input. Choose the protocol corresponding to the library.\nExample: Supply fr-unstranded with --library-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-type"
          }
        },
        {
          "id": "frag_len_mean",
          "label": "Frag len mean",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--frag-len-mean"
          },
          "doc": "Purpose: Average fragment length (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 200.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 200 with --frag-len-mean.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-mean",
            "short": "-m"
          }
        },
        {
          "id": "frag_len_std_dev",
          "label": "Frag len std dev",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--frag-len-std-dev"
          },
          "doc": "Purpose: Fragment length std deviation (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 80.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 80 with --frag-len-std-dev.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-std-dev",
            "short": "-s"
          }
        },
        {
          "id": "max_mle_iterations",
          "label": "Max mle iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--max-mle-iterations"
          },
          "doc": "Purpose: Maximum iterations allowed for MLE calculation.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 5000.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 5000 with --max-mle-iterations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-mle-iterations"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Log-friendly verbose processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "quiet",
          "label": "Quiet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Log-friendly quiet processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "seed",
          "label": "Seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--seed"
          },
          "doc": "Purpose: Value of random number generator seed.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 0.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 17 with --seed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "no_update_check",
          "label": "No update check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--no-update-check"
          },
          "doc": "Purpose: Do not contact server to check for update availability.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the executable uses its compiled update-check behavior.\nConditions: Local validation runs without network access.\nExample: Enable --no-update-check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-update-check"
          }
        },
        {
          "id": "max_bundle_frags",
          "label": "Max bundle frags",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--max-bundle-frags"
          },
          "doc": "Purpose: Maximum fragments allowed in a bundle before skipping.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: the binary help prints 500000, while v2.2.1 common.cpp initializes 1000000. Set a value explicitly when the exact threshold matters.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 500000 with --max-bundle-frags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-bundle-frags"
          }
        },
        {
          "id": "max_frag_multihits",
          "label": "Max frag multihits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--max-frag-multihits"
          },
          "doc": "Purpose: Maximum number of alignments allowed per fragment.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 10000000 in common.cpp, described as unlimited in the native help.\nConditions: The help describes the default as unlimited. The fixed common.cpp initializes the cutoff to 10000000.\nExample: Supply 2 with --max-frag-multihits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-frag-multihits"
          }
        },
        {
          "id": "no_effective_length_correction",
          "label": "No effective length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--no-effective-length-correction"
          },
          "doc": "Purpose: No effective length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-effective-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-effective-length-correction"
          }
        },
        {
          "id": "no_length_correction",
          "label": "No length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--no-length-correction"
          },
          "doc": "Purpose: No length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-length-correction"
          }
        },
        {
          "id": "reference",
          "label": "Reference transcripts",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the models to quantify.\nValue: Transcript reference GTF with matching sequence names, transcript_id and gene_id.\nIf omitted: Required for quantification.\nConditions: Use the same annotation for downstream CXB analyses.\nExample: reference.gtf"
        },
        {
          "id": "alignment",
          "label": "Aligned fragments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a named alignment file.\nValue: A coordinate-sorted SAM or BAM file. Spliced alignments normally carry XS strand information.\nIf omitted: Required for assembly or single-file quantification.\nConditions: The native SAM reader could not open the literal '-' on a finite input stream.\nExample: a1.bam"
        },
        {
          "id": "replicate_group",
          "label": "Replicate paths in one word",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 202,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read multiple alignment paths as one native condition.\nValue: Ordered paths joined with literal commas.\nIf omitted: The single alignment field supplies one library.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: a1.sam,a2.sam"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read abundances.cxb, the binary abundance archive consumed by cuffnorm and cuffdiff. Inspect downstream samples.table or read_groups.info for the files and library sizes actually represented. In the checked comma group, the stderr map summaries report 75 and 84 fragments. Downstream samples.table exposes one sample of mass 75. The downstream gene count estimates also differ from the first library alone. Do not interpret the archive as the sum of the libraries. There is no plain FPKM table at this stage.",
          "outputBinding": {
            "glob": [
              "abundances.cxb",
              "*/abundances.cxb"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Printed spellings excluded after checking the native parser: --min-alignment-count, --read-skip-fraction, --no-read-pairs, --trim-read-length, --no-scv-correction.",
          "Source-only, legacy or internal controls outside these public forms: --bias-mode, --min-mle-accuracy, --no-collapse-cond-prob.",
          "Comma-separated native groups use literal paths provisioned in the executing job. The profile has no codec to join staged File paths into a single bare-comma word. Single files can be selected and staged directly. Filenames within a group must not contain commas.",
          "A piped SAM with '-' failed to open. An extra positional alignment can be silently ignored."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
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
                "input": "output_dir"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_update_check"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              },
              {
                "input": "replicate_group"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "min-num_threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_threads"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_threads"
              }
            }
          },
          {
            "key": "known-library_type",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "transfrags"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_type"
              }
            }
          },
          {
            "key": "min-frag_len_mean",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_mean"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_mean"
              }
            }
          },
          {
            "key": "min-frag_len_std_dev",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_std_dev"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_std_dev"
              }
            }
          },
          {
            "key": "min-max_mle_iterations",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_mle_iterations"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_mle_iterations"
              }
            }
          },
          {
            "key": "min-seed",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "seed"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "seed"
              }
            }
          },
          {
            "key": "min-max_bundle_frags",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_bundle_frags"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_bundle_frags"
              }
            }
          },
          {
            "key": "min-max_frag_multihits",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_frag_multihits"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_frag_multihits"
              }
            }
          },
          {
            "key": "separate-alignment-replicate_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "replicate_group"
                }
              }
            },
            "doc": "Use one alignment operand. Additional positional words can be silently ignored.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "alignment"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "library",
            "label": "Create an abundance archive from SAM",
            "doc": "Supply the reference and one SAM. Inspect quant/abundances.cxb, then read it with cuffnorm.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "replicate_group"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the reference and one SAM. Inspect quant/abundances.cxb, then read it with cuffnorm.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "quant"
                  },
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
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-library",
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
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/quant-a1"
            ]
          },
          {
            "key": "bam",
            "label": "Quantify a sorted BAM",
            "doc": "Use the same reference for quantification and downstream normalization. Confirm the reported library mass in samples.table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "replicate_group"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the same reference for quantification and downstream normalization. Confirm the reported library mass in samples.table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "quant"
                  },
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
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bam",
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
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/quant-bam"
            ]
          },
          {
            "key": "replicates",
            "label": "Read replicate paths from one operand",
            "doc": "Provision both SAM files. Inspect both map summaries on stderr and read back the resulting quant/abundances.cxb before assigning it a sample identity.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "replicate_group"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "alignment"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "replicate_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision both SAM files. Inspect both map summaries on stderr and read back the resulting quant/abundances.cxb before assigning it a sample identity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "quant"
                  },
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
                      "input": "replicate_group"
                    },
                    "value": "a1.sam,a2.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-replicates",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "replicate_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "replicate_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/quant-comma"
            ]
          },
          {
            "key": "mask",
            "label": "Quantify with annotated regions masked",
            "doc": "Supply the mask GTF in the same coordinates and look for masked/abundances.cxb.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "replicate_group"
              }
            ],
            "common": [
              {
                "input": "mask_file"
              },
              {
                "input": "reference"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the mask GTF in the same coordinates and look for masked/abundances.cxb.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mask_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "mask.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "masked"
                  },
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
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mask",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "mask_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/quant-mask"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-cuffquant"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read abundances.cxb, the binary abundance archive consumed by cuffnorm and cuffdiff. Inspect downstream samples.table or read_groups.info for the files and library sizes actually represented. In the checked comma group, the stderr map summaries report 75 and 84 fragments. Downstream samples.table exposes one sample of mass 75. The downstream gene count estimates also differ from the first library alone. Do not interpret the archive as the sum of the libraries. There is no plain FPKM table at this stage.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Quantify against a fixed transcript GTF with one alignment operand. The binary reads the first positional word after the reference. It can split that word at commas and inspect multiple replicates. Additional positional words can be silently ignored. The printed cuffdiff synopsis is misleading."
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
      "id": "#cuffdiff",
      "class": "CommandLineTool",
      "label": "Test differential expression",
      "doc": "Compare two or more conditions against a common reference GTF, from coordinate-sorted alignments or compatible Cuffquant archives. A condition is one positional word; commas separate biological replicates within it. A headered sample sheet can describe any number of conditions and replicates. The packaged default model completed for two single libraries and for two replicated conditions in the offline tests. With no replication the program switches to blind dispersion. Replicated Poisson examples demonstrate a separate model choice.",
      "baseCommand": [
        "taf-cufflinks",
        "cuffdiff"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write all output files to this directory.\nValue: A writable result directory. A new relative child of the job directory keeps products together.\nIf omitted: Native behavior when absent: ./.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply out with --output-dir.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "labels",
          "label": "Labels",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--labels",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Comma-separated list of condition labels.\nValue: Exactly one label per condition, joined with literal commas in condition order. Use simple unique names without commas.\nIf omitted: Native behavior when absent: labels q1, q2, and so on.\nConditions: Labels are matched to condition groups, independently of the number of replicates in a group.\nExample: Supply left,right with --labels.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels",
            "short": "-L"
          }
        },
        {
          "id": "fdr",
          "label": "Fdr",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--FDR"
          },
          "doc": "Purpose: False discovery rate used in testing.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.05.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 0.05 with --FDR.",
          "taffish:cli": {
            "origin": "local",
            "long": "--FDR"
          }
        },
        {
          "id": "mask_file",
          "label": "Mask file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--mask-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Ignore all alignment within transcripts in this file.\nValue: Annotation GTF for genomic features whose alignments should be excluded.\nIf omitted: Native behavior when absent: no annotation mask.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply mask.gtf with --mask-file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mask-file",
            "short": "-M"
          }
        },
        {
          "id": "contrast_file",
          "label": "Contrast file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--contrast-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Perform the constrasts specified in this file.\nValue: Tab-delimited contrast file. Provide a header and one pair of supplied condition labels per subsequent row.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply contrasts.tsv with --contrast-file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contrast-file",
            "short": "-C"
          }
        },
        {
          "id": "frag_bias_correct",
          "label": "Frag bias correct",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--frag-bias-correct",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use bias correction - reference fasta required.\nValue: Matching reference genomic FASTA for fragment sequence bias estimation.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply genome.fa with --frag-bias-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-bias-correct",
            "short": "-b"
          }
        },
        {
          "id": "multi_read_correct",
          "label": "Multi read correct",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--multi-read-correct"
          },
          "doc": "Purpose: Use 'rescue method' for multi-reads.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --multi-read-correct.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multi-read-correct",
            "short": "-u"
          }
        },
        {
          "id": "num_threads",
          "label": "Num threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--num-threads"
          },
          "doc": "Purpose: Number of threads used during quantification.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-threads",
            "short": "-p"
          }
        },
        {
          "id": "no_diff",
          "label": "No diff",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--no-diff"
          },
          "doc": "Purpose: Don't generate differential analysis files.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Read output contents before interpreting differential tables. The executable may create header-only files.\nExample: Enable --no-diff.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-diff"
          }
        },
        {
          "id": "no_js_tests",
          "label": "No js tests",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--no-js-tests"
          },
          "doc": "Purpose: Don't perform isoform switching tests.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-js-tests.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-js-tests"
          }
        },
        {
          "id": "time_series",
          "label": "Time series",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--time-series"
          },
          "doc": "Purpose: Treat samples as a time-series.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --time-series.",
          "taffish:cli": {
            "origin": "local",
            "long": "--time-series",
            "short": "-T"
          }
        },
        {
          "id": "library_type",
          "label": "Library type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--library-type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Library prep used for input reads.\nValue: One of ff-firststrand, ff-secondstrand, ff-unstranded, fr-firststrand, fr-secondstrand, fr-unstranded, transfrags. Match the orientation and strandedness of the prepared library.\nIf omitted: Native behavior when absent: fr-unstranded.\nConditions: transfrags is intended for transcript-model input. Choose the protocol corresponding to the library.\nExample: Supply fr-unstranded with --library-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-type"
          }
        },
        {
          "id": "dispersion_method",
          "label": "Dispersion method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--dispersion-method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Method used to estimate dispersion models.\nValue: pooled, per-condition, blind, or poisson. Per-condition needs replicated groups. Without any replicates the executable selects blind.\nIf omitted: Native behavior when absent: pooled.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply pooled with --dispersion-method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dispersion-method"
          }
        },
        {
          "id": "library_norm_method",
          "label": "Library norm method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--library-norm-method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Method used to normalize library sizes.\nValue: Choose geometric, classic-fpkm or quartile.\nIf omitted: Native behavior when absent: geometric.\nConditions: Choose the same normalization basis when comparing matrix columns. The form covers the three normalization methods advertised by this binary.\nExample: Supply geometric with --library-norm-method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-norm-method"
          }
        },
        {
          "id": "frag_len_mean",
          "label": "Frag len mean",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--frag-len-mean"
          },
          "doc": "Purpose: Average fragment length (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 200.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 200 with --frag-len-mean.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-mean",
            "short": "-m"
          }
        },
        {
          "id": "frag_len_std_dev",
          "label": "Frag len std dev",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--frag-len-std-dev"
          },
          "doc": "Purpose: Fragment length std deviation (unpaired reads only).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 80.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 80 with --frag-len-std-dev.",
          "taffish:cli": {
            "origin": "local",
            "long": "--frag-len-std-dev",
            "short": "-s"
          }
        },
        {
          "id": "min_alignment_count",
          "label": "Min alignment count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--min-alignment-count"
          },
          "doc": "Purpose: Minimum number of alignments in a locus for testing.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 10.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --min-alignment-count.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-alignment-count",
            "short": "-c"
          }
        },
        {
          "id": "max_mle_iterations",
          "label": "Max mle iterations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--max-mle-iterations"
          },
          "doc": "Purpose: Maximum iterations allowed for MLE calculation.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 5000.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 5000 with --max-mle-iterations.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-mle-iterations"
          }
        },
        {
          "id": "compatible_hits_norm",
          "label": "Compatible hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--compatible-hits-norm"
          },
          "doc": "Purpose: Count hits compatible with reference RNAs only.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: TRUE.\nConditions: Choose one denominator. Count fragments compatible with the reference transcripts.\nExample: Enable --compatible-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compatible-hits-norm"
          }
        },
        {
          "id": "total_hits_norm",
          "label": "Total hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--total-hits-norm"
          },
          "doc": "Purpose: Count all hits for normalization.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Choose one denominator for a run.\nExample: Enable --total-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--total-hits-norm"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Log-friendly verbose processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "quiet",
          "label": "Quiet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Log-friendly quiet processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "seed",
          "label": "Seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--seed"
          },
          "doc": "Purpose: Value of random number generator seed.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 0.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 17 with --seed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "no_update_check",
          "label": "No update check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--no-update-check"
          },
          "doc": "Purpose: Do not contact server to check for update availability.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the executable uses its compiled update-check behavior.\nConditions: Local validation runs without network access.\nExample: Enable --no-update-check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-update-check"
          }
        },
        {
          "id": "emit_count_tables",
          "label": "Emit count tables",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--emit-count-tables"
          },
          "doc": "Purpose: Print count tables used to fit overdispersion.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Use with the selected command and its required positional inputs. The native program labels this spelling deprecated. Use a current named method for new analyses.\nExample: Enable --emit-count-tables.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-count-tables"
          }
        },
        {
          "id": "max_bundle_frags",
          "label": "Max bundle frags",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--max-bundle-frags"
          },
          "doc": "Purpose: Maximum fragments allowed in a bundle before skipping.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: the binary help prints 500000, while v2.2.1 common.cpp initializes 1000000. Set a value explicitly when the exact threshold matters.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 500000 with --max-bundle-frags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-bundle-frags"
          }
        },
        {
          "id": "num_frag_count_draws",
          "label": "Num frag count draws",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--num-frag-count-draws"
          },
          "doc": "Purpose: Number of fragment generation samples.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 100.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-frag-count-draws.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-frag-count-draws"
          }
        },
        {
          "id": "num_frag_assign_draws",
          "label": "Num frag assign draws",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--num-frag-assign-draws"
          },
          "doc": "Purpose: Number of fragment assignment samples per generation.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 50.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-frag-assign-draws.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-frag-assign-draws"
          }
        },
        {
          "id": "max_frag_multihits",
          "label": "Max frag multihits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--max-frag-multihits"
          },
          "doc": "Purpose: Maximum number of alignments allowed per fragment.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 10000000 in common.cpp, described as unlimited in the native help.\nConditions: The help describes the default as unlimited. The fixed common.cpp initializes the cutoff to 10000000.\nExample: Supply 2 with --max-frag-multihits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-frag-multihits"
          }
        },
        {
          "id": "min_outlier_p",
          "label": "Min outlier p",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--min-outlier-p"
          },
          "doc": "Purpose: Min replicate p value to admit for testing.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Marked deprecated by the native help. Do not infer a change to the fitted model solely from parser acceptance. The native program labels this spelling deprecated. Use a current named method for new analyses.\nExample: Supply 0.1 with --min-outlier-p.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-outlier-p"
          }
        },
        {
          "id": "min_reps_for_js_test",
          "label": "Min reps for js test",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--min-reps-for-js-test"
          },
          "doc": "Purpose: Replicates needed for relative isoform shift testing.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 3.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 3 with --min-reps-for-js-test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-reps-for-js-test"
          }
        },
        {
          "id": "no_effective_length_correction",
          "label": "No effective length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--no-effective-length-correction"
          },
          "doc": "Purpose: No effective length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-effective-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-effective-length-correction"
          }
        },
        {
          "id": "no_length_correction",
          "label": "No length correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--no-length-correction"
          },
          "doc": "Purpose: No length correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --no-length-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-length-correction"
          }
        },
        {
          "id": "upper_quartile_norm",
          "label": "Upper quartile norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--upper-quartile-norm"
          },
          "doc": "Purpose: Deprecated, use --library-norm-method.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Use with the selected command and its required positional inputs. The native program labels this spelling deprecated. Use a current named method for new analyses.\nExample: Enable --upper-quartile-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--upper-quartile-norm",
            "short": "-N"
          }
        },
        {
          "id": "geometric_norm",
          "label": "Geometric norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--geometric-norm"
          },
          "doc": "Purpose: Deprecated, use --library-norm-method.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Use with the selected command and its required positional inputs. The native program labels this spelling deprecated. Use a current named method for new analyses.\nExample: Enable --geometric-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometric-norm"
          }
        },
        {
          "id": "raw_mapped_norm",
          "label": "Raw mapped norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--raw-mapped-norm"
          },
          "doc": "Purpose: Deprecated, use --library-norm-method.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Use with the selected command and its required positional inputs. The native program labels this spelling deprecated. Use a current named method for new analyses.\nExample: Enable --raw-mapped-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--raw-mapped-norm"
          }
        },
        {
          "id": "poisson_dispersion",
          "label": "Poisson dispersion",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--poisson-dispersion"
          },
          "doc": "Purpose: Deprecated, use --dispersion-method.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the current normalization or estimation setting.\nConditions: Prints a deprecation warning. Select --dispersion-method poisson to change the model.\nExample: Enable --poisson-dispersion.",
          "taffish:cli": {
            "origin": "local",
            "long": "--poisson-dispersion"
          }
        },
        {
          "id": "read_skip_fraction",
          "label": "Read skip fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--read-skip-fraction"
          },
          "doc": "Purpose: Skip a random subset of reads this size.\nValue: A number from 0 to 1 inclusive.\nIf omitted: Native behavior when absent: 0.0.\nConditions: Debugging only. Using this option changes which reads contribute to the calculation.\nExample: Supply 0.1 with --read-skip-fraction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-skip-fraction"
          }
        },
        {
          "id": "no_read_pairs",
          "label": "No read pairs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--no-read-pairs"
          },
          "doc": "Purpose: Break all read pairs.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Debugging only. Paired fragments are treated as individual reads.\nExample: Enable --no-read-pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-read-pairs"
          }
        },
        {
          "id": "trim_read_length",
          "label": "Trim read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--trim-read-length"
          },
          "doc": "Purpose: Trim reads to be this long (keep 5' end).\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: none.\nConditions: Debugging only. Keep the 5-prime end.\nExample: Supply 40 with --trim-read-length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim-read-length"
          }
        },
        {
          "id": "no_scv_correction",
          "label": "No scv correction",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--no-scv-correction"
          },
          "doc": "Purpose: Disable SCV correction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: This is a debugging switch for squared coefficient of variation correction.\nExample: Enable --no-scv-correction.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-scv-correction"
          }
        },
        {
          "id": "use_sample_sheet",
          "label": "Use sample sheet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--use-sample-sheet"
          },
          "doc": "Purpose: Read the positional operand after the reference as a tab-separated sample sheet.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: read positional condition groups.\nConditions: The first row is a header. Each remaining row contains a path and condition separated by a tab. Provision paths in the execution environment.\nExample: Enable --use-sample-sheet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-sample-sheet"
          }
        },
        {
          "id": "reference",
          "label": "Reference transcripts",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Define genes and transcripts for all conditions.\nValue: Transcript reference GTF with matching sequence names, transcript_id and gene_id.\nIf omitted: Required for analysis.\nConditions: Use the original matching annotation for CXB input.\nExample: reference.gtf"
        },
        {
          "id": "first_file",
          "label": "First condition file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select a single replicate for this condition.\nValue: One compatible CXB or coordinate-sorted alignment.\nIf omitted: Use the corresponding group field or a sample sheet.\nConditions: The reference and every condition must use matching coordinates.\nExample: a1.cxb"
        },
        {
          "id": "first_group",
          "label": "First replicate group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 202,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect multiple replicates for one condition in a single native operand.\nValue: Comma-joined relative or absolute paths available to the job.\nIf omitted: Use a single staged file or a sample sheet.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: a1.sam,a2.sam"
        },
        {
          "id": "second_file",
          "label": "Second condition file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 203,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select a single replicate for this condition.\nValue: One compatible CXB or coordinate-sorted alignment.\nIf omitted: Use the corresponding group field or a sample sheet.\nConditions: The reference and every condition must use matching coordinates.\nExample: b1.cxb"
        },
        {
          "id": "second_group",
          "label": "Second replicate group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 204,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect multiple replicates for one condition in a single native operand.\nValue: Comma-joined relative or absolute paths available to the job.\nIf omitted: Use a single staged file or a sample sheet.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: b1.sam,b2.sam"
        },
        {
          "id": "additional_groups",
          "label": "Additional conditions",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 205,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Append conditions after the first two while preserving their order.\nValue: One string per condition. Commas inside a string separate that condition's replicates.\nIf omitted: Compare only the first two conditions.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: A third condition can be b2.sam."
        },
        {
          "id": "sample_sheet",
          "label": "Sample sheet",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 207,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read paths and condition labels from the native tabular format.\nValue: A TSV with a header, then sample path and condition, one replicate per row.\nIf omitted: Supply regular positional groups.\nConditions: Enable --use-sample-sheet and provision every path named in it.\nExample: samples-cxb.tsv"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read gene_exp.diff and isoform_exp.diff for status, sample_1, sample_2, expression values, log2(value_2/value_1), p_value, adjusted q_value and significant. Read read_groups.info and the tracking files for sample identities and abundance. Inspect row status before reporting any test. Under --no-diff inspect the actual row count before using a .diff file.",
          "outputBinding": {
            "glob": [
              "*.diff",
              "*/*.diff",
              "*.fpkm_tracking",
              "*/*.fpkm_tracking",
              "*.count_tracking",
              "*/*.count_tracking",
              "*.read_group_tracking",
              "*/*.read_group_tracking",
              "*.info",
              "*/*.info"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Source-only, legacy or internal controls outside these public forms: --bias-mode, --cov-delta, --locus-count-dispersion, --max-intron-length, --min-isoform-fraction, --min-mle-accuracy, --no-collapse-cond-prob, --norm-standards-file, --num-importance-samples, --pre-mrna-fraction, --transcript-score-thresh.",
          "Comma-separated native groups use literal paths provisioned in the executing job. The profile has no codec to join staged File paths into a single bare-comma word. Single files can be selected and staged directly. Filenames within a group must not contain commas.",
          "Only the normalization methods listed in this executable's public help are included for differential expression."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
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
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_update_check"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "range-fdr",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "fdr"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "fdr"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "fdr"
              }
            }
          },
          {
            "key": "min-num_threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_threads"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_threads"
              }
            }
          },
          {
            "key": "known-library_type",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "transfrags"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_type"
              }
            }
          },
          {
            "key": "known-dispersion_method",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "dispersion_method"
                  },
                  "value": "pooled"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "dispersion_method"
                  },
                  "value": "blind"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "dispersion_method"
                  },
                  "value": "per-condition"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "dispersion_method"
                  },
                  "value": "poisson"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dispersion_method"
              }
            }
          },
          {
            "key": "known-library_norm_method",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "geometric"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "classic-fpkm"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "quartile"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_norm_method"
              }
            }
          },
          {
            "key": "min-frag_len_mean",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_mean"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_mean"
              }
            }
          },
          {
            "key": "min-frag_len_std_dev",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "frag_len_std_dev"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frag_len_std_dev"
              }
            }
          },
          {
            "key": "min-min_alignment_count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_alignment_count"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_alignment_count"
              }
            }
          },
          {
            "key": "min-max_mle_iterations",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_mle_iterations"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_mle_iterations"
              }
            }
          },
          {
            "key": "min-seed",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "seed"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "seed"
              }
            }
          },
          {
            "key": "min-max_bundle_frags",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_bundle_frags"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_bundle_frags"
              }
            }
          },
          {
            "key": "min-num_frag_count_draws",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_frag_count_draws"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_frag_count_draws"
              }
            }
          },
          {
            "key": "min-num_frag_assign_draws",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_frag_assign_draws"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_frag_assign_draws"
              }
            }
          },
          {
            "key": "min-max_frag_multihits",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "max_frag_multihits"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_frag_multihits"
              }
            }
          },
          {
            "key": "range-min_outlier_p",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "min_outlier_p"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "min_outlier_p"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_outlier_p"
              }
            }
          },
          {
            "key": "min-min_reps_for_js_test",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "min_reps_for_js_test"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_reps_for_js_test"
              }
            }
          },
          {
            "key": "range-read_skip_fraction",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "read_skip_fraction"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "read_skip_fraction"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Choose a value on the 0 to 1 scale.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "read_skip_fraction"
              }
            }
          },
          {
            "key": "min-trim_read_length",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "trim_read_length"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim_read_length"
              }
            }
          },
          {
            "key": "mass-denominator",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "total_hits_norm"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "total_hits_norm"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Select only one fragment-count denominator.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "compatible_hits_norm"
              },
              "value": true
            }
          },
          {
            "key": "separate-first_file-first_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_group"
                }
              }
            },
            "doc": "Choose one representation of this condition.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "first_file"
              }
            }
          },
          {
            "key": "separate-second_file-second_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_group"
                }
              }
            },
            "doc": "Choose one representation of this condition.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "second_file"
              }
            }
          },
          {
            "key": "sheet-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            },
            "doc": "A sample-sheet call requires the actual sheet.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "use_sample_sheet"
              },
              "value": true
            }
          },
          {
            "key": "sheet-mode",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "use_sample_sheet"
              },
              "value": true
            },
            "doc": "Enable sheet parsing for a sample-sheet operand.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-first_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_file"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-second_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_file"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-first_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_group"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-second_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_group"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-additional_groups",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "additional_groups"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Compare two single libraries",
            "doc": "Provide one staged BAM for each condition. The program switches to blind dispersion when neither condition has replicates. Inspect out/gene_exp.diff and read_groups.info.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one staged BAM for each condition. The program switches to blind dispersion when neither condition has replicates. Inspect out/gene_exp.diff and read_groups.info.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.bam"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-04/runs/diff-two-default"
            ]
          },
          {
            "key": "default-replicates",
            "label": "Fit the default dispersion model to replicates",
            "doc": "Provision two BAMs per group and read out/gene_exp.diff. This example ran to completion after extending the original diagnostic time budget.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision two BAMs per group and read out/gene_exp.diff. This example ran to completion after extending the original diagnostic time budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.bam,a2.bam"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.bam,b2.bam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-default-replicates",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-04/runs/diff-replicates-default"
            ]
          },
          {
            "key": "replicates-poisson",
            "label": "Compare two replicated conditions",
            "doc": "Provision two SAMs per condition. The Poisson option selects the variance model for this demonstration. Inspect all test status and q_value fields in out/gene_exp.diff.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "dispersion_method"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision two SAMs per condition. The Poisson option selects the variance model for this demonstration. Inspect all test status and q_value fields in out/gene_exp.diff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.sam,a2.sam"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.sam,b2.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-replicates-poisson",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dispersion_method"
                      },
                      "value": "poisson"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-positional"
            ]
          },
          {
            "key": "sheet",
            "label": "Read replicates from a sample sheet",
            "doc": "Provision the paths named in the tab-separated sheet. Compare the conditions recorded in out/read_groups.info with the labels in out/gene_exp.diff.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "labels"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "first_file"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              }
            ],
            "common": [
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision the paths named in the tab-separated sheet. Compare the conditions recorded in out/read_groups.info with the labels in out/gene_exp.diff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "use_sample_sheet"
                    },
                    "value": true
                  },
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
                      "input": "sample_sheet"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples-sam.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sheet",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "use_sample_sheet"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sample_sheet"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-sheet"
            ]
          },
          {
            "key": "quantified",
            "label": "Compare prequantified CXB replicates",
            "doc": "Use CXBs generated from the same reference and compatible quantification options. Inspect out/gene_exp.diff.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use CXBs generated from the same reference and compatible quantification options. Inspect out/gene_exp.diff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.cxb,a2.cxb"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.cxb,b2.cxb"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quantified",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-cxb"
            ]
          },
          {
            "key": "contrast",
            "label": "Run a named contrast",
            "doc": "Supply a headered two-column contrast file. Its labels must match the two conditions. Read the reported direction from sample_1 and sample_2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "labels"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "contrast_file"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a headered two-column contrast file. Its labels must match the two conditions. Read the reported direction from sample_1 and sample_2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
                  {
                    "ref": {
                      "input": "contrast_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "contrasts.tsv"
                    }
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.sam,a2.sam"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.sam,b2.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contrast",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "contrast_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-contrast"
            ]
          },
          {
            "key": "ordered",
            "label": "Compare successive conditions",
            "doc": "The extra operand adds a third condition. Inspect the condition pairs in out/gene_exp.diff.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "time_series"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_group"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "time_series"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The extra operand adds a third condition. Inspect the condition pairs in out/gene_exp.diff.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "time_series"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "first,middle,last"
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.sam,a2.sam"
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "additional_groups"
                    },
                    "value": [
                      "b2.sam"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ordered",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "time_series"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "additional_groups"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "additional_groups"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-adjacent"
            ]
          },
          {
            "key": "tracking",
            "label": "Generate expression tracking",
            "doc": "Select --no-diff and use out/genes.fpkm_tracking and read_groups.info for abundance and sample identity.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "dispersion_method"
              },
              {
                "input": "no_diff"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "labels"
              },
              {
                "input": "fdr"
              },
              {
                "input": "mask_file"
              },
              {
                "input": "contrast_file"
              },
              {
                "input": "frag_bias_correct"
              },
              {
                "input": "multi_read_correct"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "no_js_tests"
              },
              {
                "input": "time_series"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "frag_len_mean"
              },
              {
                "input": "frag_len_std_dev"
              },
              {
                "input": "min_alignment_count"
              },
              {
                "input": "max_mle_iterations"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "emit_count_tables"
              },
              {
                "input": "max_bundle_frags"
              },
              {
                "input": "num_frag_count_draws"
              },
              {
                "input": "num_frag_assign_draws"
              },
              {
                "input": "max_frag_multihits"
              },
              {
                "input": "min_outlier_p"
              },
              {
                "input": "min_reps_for_js_test"
              },
              {
                "input": "no_effective_length_correction"
              },
              {
                "input": "no_length_correction"
              },
              {
                "input": "upper_quartile_norm"
              },
              {
                "input": "geometric_norm"
              },
              {
                "input": "raw_mapped_norm"
              },
              {
                "input": "poisson_dispersion"
              },
              {
                "input": "read_skip_fraction"
              },
              {
                "input": "no_read_pairs"
              },
              {
                "input": "trim_read_length"
              },
              {
                "input": "no_scv_correction"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "no_diff"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select --no-diff and use out/genes.fpkm_tracking and read_groups.info for abundance and sample identity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "dispersion_method"
                    },
                    "value": "poisson"
                  },
                  {
                    "ref": {
                      "input": "no_diff"
                    },
                    "value": true
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.sam,a2.sam"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.sam,b2.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tracking",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_diff"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/diff-track"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-cuffdiff"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read gene_exp.diff and isoform_exp.diff for status, sample_1, sample_2, expression values, log2(value_2/value_1), p_value, adjusted q_value and significant. Read read_groups.info and the tracking files for sample identities and abundance. Inspect row status before reporting any test. Under --no-diff inspect the actual row count before using a .diff file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Compare two or more conditions against a common reference GTF, from coordinate-sorted alignments or compatible Cuffquant archives. A condition is one positional word; commas separate biological replicates within it. A headered sample sheet can describe any number of conditions and replicates. The packaged default model completed for two single libraries and for two replicated conditions in the offline tests. With no replication the program switches to blind dispersion. Replicated Poisson examples demonstrate a separate model choice."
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
      "id": "#cuffnorm",
      "class": "CommandLineTool",
      "label": "Normalize expression across samples",
      "doc": "Compute normalized abundance and fragment-count estimates for matched conditions. Supply a common transcript GTF and at least two groups. CXB is the advertised input; this release also reads coordinate-sorted SAM alignments. A sample sheet can enumerate multiple replicates per condition.",
      "baseCommand": [
        "taf-cufflinks",
        "cuffnorm"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write all output files to this directory.\nValue: A writable result directory. A new relative child of the job directory keeps products together.\nIf omitted: Native behavior when absent: ./.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply out with --output-dir.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "labels",
          "label": "Labels",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--labels",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Comma-separated list of condition labels.\nValue: Exactly one label per condition, joined with literal commas in condition order. Use simple unique names without commas.\nIf omitted: Native behavior when absent: labels q1, q2, and so on.\nConditions: Labels are matched to condition groups, independently of the number of replicates in a group.\nExample: Supply left,right with --labels.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels",
            "short": "-L"
          }
        },
        {
          "id": "norm_standards_file",
          "label": "Norm standards file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--norm-standards-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Housekeeping/spike genes to normalize libraries.\nValue: Text file with a header and one reference gene ID per row for normalization.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply standards.txt with --norm-standards-file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--norm-standards-file"
          }
        },
        {
          "id": "num_threads",
          "label": "Num threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--num-threads"
          },
          "doc": "Purpose: Number of threads used during quantification.\nValue: A positive integer.\nIf omitted: Native behavior when absent: 1.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 2 with --num-threads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--num-threads",
            "short": "-p"
          }
        },
        {
          "id": "library_type",
          "label": "Library type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--library-type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Library prep used for input reads.\nValue: One of ff-firststrand, ff-secondstrand, ff-unstranded, fr-firststrand, fr-secondstrand, fr-unstranded, transfrags. Match the orientation and strandedness of the prepared library.\nIf omitted: Native behavior when absent: fr-unstranded.\nConditions: transfrags is intended for transcript-model input. Choose the protocol corresponding to the library.\nExample: Supply fr-unstranded with --library-type.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-type"
          }
        },
        {
          "id": "library_norm_method",
          "label": "Library norm method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--library-norm-method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Method used to normalize library sizes.\nValue: Choose geometric, classic-fpkm, quartile or source-only estimated-absolute.\nIf omitted: Native behavior when absent: geometric.\nConditions: Choose the same normalization basis when comparing matrix columns. The hidden estimated-absolute method is tested with prequantified CXB input only.\nExample: Supply geometric with --library-norm-method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-norm-method"
          }
        },
        {
          "id": "output_format",
          "label": "Output format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--output-format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Format for output tables.\nValue: simple-table writes matrices and attribute tables. cuffdiff writes tracking files.\nIf omitted: Native behavior when absent: simple-table.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply simple-table with --output-format.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format"
          }
        },
        {
          "id": "compatible_hits_norm",
          "label": "Compatible hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--compatible-hits-norm"
          },
          "doc": "Purpose: Count hits compatible with reference RNAs only.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: TRUE.\nConditions: Choose one denominator. Count fragments compatible with the reference transcripts.\nExample: Enable --compatible-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compatible-hits-norm"
          }
        },
        {
          "id": "total_hits_norm",
          "label": "Total hits norm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--total-hits-norm"
          },
          "doc": "Purpose: Count all hits for normalization.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: Choose one denominator for a run.\nExample: Enable --total-hits-norm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--total-hits-norm"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Log-friendly verbose processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "quiet",
          "label": "Quiet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Log-friendly quiet processing (no progress bar).\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: FALSE.\nConditions: The last verbosity switch takes effect if both are supplied.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "seed",
          "label": "Seed",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--seed"
          },
          "doc": "Purpose: Value of random number generator seed.\nValue: A nonnegative integer.\nIf omitted: Native behavior when absent: 0.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply 17 with --seed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed"
          }
        },
        {
          "id": "no_update_check",
          "label": "No update check",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--no-update-check"
          },
          "doc": "Purpose: Do not contact server to check for update availability.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: the executable uses its compiled update-check behavior.\nConditions: Local validation runs without network access.\nExample: Enable --no-update-check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-update-check"
          }
        },
        {
          "id": "use_sample_sheet",
          "label": "Use sample sheet",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--use-sample-sheet"
          },
          "doc": "Purpose: Read the positional operand after the reference as a tab-separated sample sheet.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: read positional condition groups.\nConditions: The first row is a header. Each remaining row contains a path and condition separated by a tab. Provision paths in the execution environment.\nExample: Enable --use-sample-sheet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use-sample-sheet"
          }
        },
        {
          "id": "reference",
          "label": "Reference transcripts",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Define genes and transcripts for all conditions.\nValue: Transcript reference GTF with matching sequence names, transcript_id and gene_id.\nIf omitted: Required for analysis.\nConditions: Use the original matching annotation for CXB input.\nExample: reference.gtf"
        },
        {
          "id": "first_file",
          "label": "First condition file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select a single replicate for this condition.\nValue: One compatible CXB or coordinate-sorted alignment.\nIf omitted: Use the corresponding group field or a sample sheet.\nConditions: The reference and every condition must use matching coordinates.\nExample: a1.cxb"
        },
        {
          "id": "first_group",
          "label": "First replicate group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 202,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect multiple replicates for one condition in a single native operand.\nValue: Comma-joined relative or absolute paths available to the job.\nIf omitted: Use a single staged file or a sample sheet.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: a1.sam,a2.sam"
        },
        {
          "id": "second_file",
          "label": "Second condition file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 203,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select a single replicate for this condition.\nValue: One compatible CXB or coordinate-sorted alignment.\nIf omitted: Use the corresponding group field or a sample sheet.\nConditions: The reference and every condition must use matching coordinates.\nExample: b1.cxb"
        },
        {
          "id": "second_group",
          "label": "Second replicate group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 204,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Collect multiple replicates for one condition in a single native operand.\nValue: Comma-joined relative or absolute paths available to the job.\nIf omitted: Use a single staged file or a sample sheet.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: b1.sam,b2.sam"
        },
        {
          "id": "additional_groups",
          "label": "Additional conditions",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 205,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Append conditions after the first two while preserving their order.\nValue: One string per condition. Commas inside a string separate that condition's replicates.\nIf omitted: Compare only the first two conditions.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: A third condition can be b2.sam."
        },
        {
          "id": "sample_sheet",
          "label": "Sample sheet",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 207,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read paths and condition labels from the native tabular format.\nValue: A TSV with a header, then sample path and condition, one replicate per row.\nIf omitted: Supply regular positional groups.\nConditions: Enable --use-sample-sheet and provision every path named in it.\nExample: samples-cxb.tsv"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read genes.count_table for normalized count estimates and genes.fpkm_table for length- and library-normalized FPKM. Join their column names to samples.table.sample_id, which identifies the source file, total_mass and scale factors. Column order need not equal input order. With --output-format cuffdiff read *.count_tracking, *.fpkm_tracking, *.read_group_tracking and read_groups.info.",
          "outputBinding": {
            "glob": [
              "*.count_table",
              "*/*.count_table",
              "*.fpkm_table",
              "*/*.fpkm_table",
              "*.attr_table",
              "*/*.attr_table",
              "samples.table",
              "*/samples.table",
              "*.count_tracking",
              "*/*.count_tracking",
              "*.fpkm_tracking",
              "*/*.fpkm_tracking",
              "*.read_group_tracking",
              "*/*.read_group_tracking",
              "*.info",
              "*/*.info"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Source-only, legacy or internal controls outside these public forms: --max-bundle-frags.",
          "Comma-separated native groups use literal paths provisioned in the executing job. The profile has no codec to join staged File paths into a single bare-comma word. Single files can be selected and staged directly. Filenames within a group must not contain commas."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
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
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_update_check"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "min-num_threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "num_threads"
              },
              "value": 1
            },
            "doc": "Use an integer at least 1.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "num_threads"
              }
            }
          },
          {
            "key": "known-library_type",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "ff-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-firststrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-secondstrand"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "fr-unstranded"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_type"
                  },
                  "value": "transfrags"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_type"
              }
            }
          },
          {
            "key": "known-library_norm_method",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "geometric"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "classic-fpkm"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "quartile"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "library_norm_method"
                  },
                  "value": "estimated-absolute"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "library_norm_method"
              }
            }
          },
          {
            "key": "known-output_format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "simple-table"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "cuffdiff"
                }
              ]
            },
            "doc": "Select a documented method or library type for this executable.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output_format"
              }
            }
          },
          {
            "key": "min-seed",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "seed"
              },
              "value": 0
            },
            "doc": "Use an integer at least 0.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "seed"
              }
            }
          },
          {
            "key": "mass-denominator",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "total_hits_norm"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "total_hits_norm"
                  },
                  "value": false
                }
              ]
            },
            "doc": "Select only one fragment-count denominator.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "compatible_hits_norm"
              },
              "value": true
            }
          },
          {
            "key": "separate-first_file-first_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_group"
                }
              }
            },
            "doc": "Choose one representation of this condition.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "first_file"
              }
            }
          },
          {
            "key": "separate-second_file-second_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_group"
                }
              }
            },
            "doc": "Choose one representation of this condition.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "second_file"
              }
            }
          },
          {
            "key": "sheet-file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            },
            "doc": "A sample-sheet call requires the actual sheet.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "use_sample_sheet"
              },
              "value": true
            }
          },
          {
            "key": "sheet-mode",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "use_sample_sheet"
              },
              "value": true
            },
            "doc": "Enable sheet parsing for a sample-sheet operand.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-first_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_file"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-second_file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_file"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-first_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "first_group"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-second_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "second_group"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          },
          {
            "key": "separate-sample_sheet-additional_groups",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "additional_groups"
                }
              }
            },
            "doc": "Use the sample sheet or positional conditions.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sample_sheet"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "archive-scaling",
            "label": "Inspect the source-only CXB scaling method",
            "doc": "Use compatible prequantified CXBs and choose estimated-absolute. Read out/samples.table for the resulting internal scales. This method is intentionally omitted from the binary help.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "library_norm_method"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible prequantified CXBs and choose estimated-absolute. Read out/samples.table for the resulting internal scales. This method is intentionally omitted from the binary help.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "library_norm_method"
                    },
                    "value": "estimated-absolute"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.cxb"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archive-scaling",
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
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "library_norm_method"
                      },
                      "value": "estimated-absolute"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-04/runs/norm-estimated-absolute"
            ]
          },
          {
            "key": "single",
            "label": "Normalize two single CXB samples",
            "doc": "Read out/genes.fpkm_table for FPKM. Join its columns to out/samples.table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read out/genes.fpkm_table for FPKM. Join its columns to out/samples.table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.cxb"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/cuffnorm-two"
            ]
          },
          {
            "key": "groups",
            "label": "Normalize replicated conditions",
            "doc": "Provision two comma-separated CXBs per group. Identify every column by sample_id before comparing normalized count estimates.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "labels"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provision two comma-separated CXBs per group. Identify every column by sample_id before comparing normalized count estimates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": "left,right"
                  },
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
                      "input": "first_group"
                    },
                    "value": "a1.cxb,a2.cxb"
                  },
                  {
                    "ref": {
                      "input": "second_group"
                    },
                    "value": "b1.cxb,b2.cxb"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-groups",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "first_group"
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
                            "input": "second_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "second_group"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/cuffnorm-replicates"
            ]
          },
          {
            "key": "sheet",
            "label": "Normalize a sample sheet",
            "doc": "Give the TSV plus its four separately accessible CXBs. Inspect out/samples.table for their mapping.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "first_file"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_file"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              }
            ],
            "common": [
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "reference"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the TSV plus its four separately accessible CXBs. Inspect out/samples.table for their mapping.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
                  {
                    "ref": {
                      "input": "use_sample_sheet"
                    },
                    "value": true
                  },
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
                      "input": "sample_sheet"
                    },
                    "value": {
                      "class": "File",
                      "location": "samples-cxb.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sheet",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "use_sample_sheet"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sample_sheet"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/cuffnorm-sheet"
            ]
          },
          {
            "key": "three",
            "label": "Compare three individual libraries",
            "doc": "The third condition is supplied as an additional path. Match q1, q2 and q3 to samples.table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "seed"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "additional_groups"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The third condition is supplied as an additional path. Match q1, q2 and q3 to samples.table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 17
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "out"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "additional_groups"
                    },
                    "value": [
                      "a2.cxb"
                    ]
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
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "additional_groups"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "additional_groups"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/cuffnorm-three"
            ]
          },
          {
            "key": "alignment",
            "label": "Normalize alignment files directly",
            "doc": "Select staged SAM files. This release also accepts alignment inputs and produces sam-out/genes.count_table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select staged SAM files. This release also accepts alignment inputs and produces sam-out/genes.count_table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "sam-out"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.sam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alignment",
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
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/norm-sam"
            ]
          },
          {
            "key": "tracking",
            "label": "Write tracking-format tables",
            "doc": "Select cuffdiff output format and inspect tracking/genes.fpkm_tracking and tracking/read_groups.info.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "output_format"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "labels"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "output_format"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select cuffdiff output format and inspect tracking/genes.fpkm_tracking and tracking/read_groups.info.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "cuffdiff"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "tracking"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.cxb"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tracking",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "output_format"
                      },
                      "value": "cuffdiff"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/norm-tracking"
            ]
          },
          {
            "key": "standards",
            "label": "Normalize against named standard genes",
            "doc": "Supply a standards file with header and reference gene ID. Read norm/samples.table for the resulting per-sample scales.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "no_update_check"
              },
              {
                "input": "norm_standards_file"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              },
              {
                "input": "labels"
              },
              {
                "input": "num_threads"
              },
              {
                "input": "library_type"
              },
              {
                "input": "library_norm_method"
              },
              {
                "input": "output_format"
              },
              {
                "input": "compatible_hits_norm"
              },
              {
                "input": "total_hits_norm"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "use_sample_sheet"
              },
              {
                "input": "first_group"
              },
              {
                "input": "second_group"
              },
              {
                "input": "additional_groups"
              },
              {
                "input": "sample_sheet"
              }
            ],
            "common": [
              {
                "input": "norm_standards_file"
              },
              {
                "input": "reference"
              },
              {
                "input": "first_file"
              },
              {
                "input": "second_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a standards file with header and reference gene ID. Read norm/samples.table for the resulting per-sample scales.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_update_check"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "norm_standards_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "standards.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "norm"
                  },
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
                      "input": "first_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.cxb"
                    }
                  },
                  {
                    "ref": {
                      "input": "second_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "b1.cxb"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-standards",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "norm_standards_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "first_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/norm-standards"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-cuffnorm"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read genes.count_table for normalized count estimates and genes.fpkm_table for length- and library-normalized FPKM. Join their column names to samples.table.sample_id, which identifies the source file, total_mass and scale factors. Column order need not equal input order. With --output-format cuffdiff read *.count_tracking, *.fpkm_tracking, *.read_group_tracking and read_groups.info.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Compute normalized abundance and fragment-count estimates for matched conditions. Supply a common transcript GTF and at least two groups. CXB is the advertised input; this release also reads coordinate-sorted SAM alignments. A sample sheet can enumerate multiple replicates per condition."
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
      "id": "#gtf-to-sam",
      "class": "CommandLineTool",
      "label": "Convert transcript models to SAM",
      "doc": "Convert a single GTF, or a comma-joined set of GTF paths, into named, headerless transcript alignment records. Specify gtf_to_sam explicitly even though the compiled usage line prints cufflinks. Each row describes an annotated transcript. Sequence and qualities are *.",
      "baseCommand": [
        "taf-cufflinks",
        "gtf_to_sam"
      ],
      "inputs": [
        {
          "id": "reference_seq",
          "label": "Reference seq",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--reference-seq",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Reference fasta file.\nValue: Genomic FASTA matching annotation sequence names.\nIf omitted: Native behavior when absent: NULL.\nConditions: Use with the selected command and its required positional inputs.\nExample: Supply genome.fa with --reference-seq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference-seq",
            "short": "-r"
          }
        },
        {
          "id": "raw_fpkm",
          "label": "Raw fpkm",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--raw-fpkm"
          },
          "doc": "Purpose: Use FPKM instead of isoform fraction.\nValue: A switch taking no value.\nIf omitted: Native behavior when absent: use isoform fractions in the ZF field.\nConditions: Use with the selected command and its required positional inputs.\nExample: Enable --raw-fpkm.",
          "taffish:cli": {
            "origin": "local",
            "long": "--raw-fpkm",
            "short": "-F"
          }
        },
        {
          "id": "annotation",
          "label": "Transcript models",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 200,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select a single staged annotation.\nValue: A GTF with exon models and transcript IDs.\nIf omitted: Use the annotation group field for several files.\nConditions: Contig names must match the intended output coordinates.\nExample: assembled-A.gtf"
        },
        {
          "id": "annotation_group",
          "label": "Multiple annotations",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Combine input annotations within the single first operand.\nValue: Comma-joined GTF paths.\nIf omitted: Use one staged GTF.\nConditions: The native parser splits a single word at literal commas. Make each path readable in the execution directory and use names without commas.\nExample: assembled-A.gtf,assembled-B.gtf"
        },
        {
          "id": "out_sam",
          "label": "Output SAM path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 202,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the file receiving the synthetic model alignments.\nValue: A writable SAM filename. Use a new relative .sam path for CWL collection.\nIf omitted: Required for conversion.\nConditions: An existing destination can be overwritten.\nExample: synthetic.sam"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read the named SAM file. POS, CIGAR and XS reproduce the annotated coordinates, exon chain and strand. ZF holds isoform fraction by default and FPKM with --raw-fpkm. These records summarize models, independently of the original sequencing reads.",
          "outputBinding": {
            "glob": [
              "*.sam",
              "*/*.sam"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Comma-separated native groups use literal paths provisioned in the executing job. The profile has no codec to join staged File paths into a single bare-comma word. Single files can be selected and staged directly. Filenames within a group must not contain commas."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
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
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Checked native invocation, required inputs and output or diagnostic on the pinned AMD64 image. See source-specific outcomes for unsupported operations."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/products-02/result.json"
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
                "input": "reference_seq"
              },
              {
                "input": "raw_fpkm"
              },
              {
                "input": "annotation"
              },
              {
                "input": "annotation_group"
              },
              {
                "input": "out_sam"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "separate-annotation-annotation_group",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "annotation_group"
                }
              }
            },
            "doc": "Supply exactly one first operand to the converter.",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "annotation"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "single",
            "label": "Convert a single model set",
            "doc": "Read synthetic.sam. Each transcript has an exon/intron CIGAR and a ZF weight.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "annotation"
              },
              {
                "input": "out_sam"
              },
              {
                "input": "reference_seq"
              },
              {
                "input": "raw_fpkm"
              },
              {
                "input": "annotation_group"
              }
            ],
            "common": [
              {
                "input": "annotation"
              },
              {
                "input": "out_sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read synthetic.sam. Each transcript has an exon/intron CIGAR and a ZF weight.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "annotation"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembled-A.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_sam"
                    },
                    "value": "synthetic.sam"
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
                      "op": "defined",
                      "ref": {
                        "input": "annotation"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_sam"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "out_sam"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/to-sam"
            ]
          },
          {
            "key": "many",
            "label": "Convert multiple provisioned GTFs",
            "doc": "Give the two GTF paths in a single comma-separated word and inspect all records in both.sam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "annotation_group"
              },
              {
                "input": "out_sam"
              },
              {
                "input": "reference_seq"
              },
              {
                "input": "raw_fpkm"
              },
              {
                "input": "annotation"
              }
            ],
            "common": [
              {
                "input": "annotation_group"
              },
              {
                "input": "out_sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the two GTF paths in a single comma-separated word and inspect all records in both.sam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "annotation_group"
                    },
                    "value": "assembled-A.gtf,assembled-B.gtf"
                  },
                  {
                    "ref": {
                      "input": "out_sam"
                    },
                    "value": "both.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-many",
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
                            "input": "annotation_group"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "annotation_group"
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
                            "input": "out_sam"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "out_sam"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/to-sam-multiple"
            ]
          },
          {
            "key": "weight",
            "label": "Preserve annotated FPKM as the weight",
            "doc": "Read ZF in weighted.sam. With the sample annotation it changes from 1 to 12.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "raw_fpkm"
              },
              {
                "input": "reference_seq"
              },
              {
                "input": "annotation"
              },
              {
                "input": "out_sam"
              },
              {
                "input": "annotation_group"
              }
            ],
            "common": [
              {
                "input": "raw_fpkm"
              },
              {
                "input": "annotation"
              },
              {
                "input": "out_sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read ZF in weighted.sam. With the sample annotation it changes from 1 to 12.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "raw_fpkm"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reference_seq"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotation"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembled-A.gtf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_sam"
                    },
                    "value": "weighted.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-weight",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "raw_fpkm"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotation"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_sam"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "out_sam"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-01/runs/to-sam-raw"
            ]
          },
          {
            "key": "usage",
            "label": "Read the native usage screen",
            "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
                "doc": "Run the named executable with no inputs. The native usage screen is on stderr and exits with status 1. The TAFFISH package help is available separately.",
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
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/usage-gtf_to_sam"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read the named SAM file. POS, CIGAR and XS reproduce the annotated coordinates, exon chain and strand. ZF holds isoform fraction by default and FPKM with --raw-fpkm. These records summarize models, independently of the original sequencing reads.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "Convert a single GTF, or a comma-joined set of GTF paths, into named, headerless transcript alignment records. Specify gtf_to_sam explicitly even though the compiled usage line prints cufflinks. Each row describes an annotated transcript. Sequence and qualities are *."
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
      "id": "#default-assembly",
      "class": "CommandLineTool",
      "label": "Assemble using the wrapper default",
      "doc": "After the wrapper delimiter, start with --output-dir so that the launcher dispatches to cufflinks. Give a coordinate-sorted SAM or BAM. Read transcripts.gtf and the FPKM tracking files in that output directory. For the full set of assembly options select the explicit cufflinks entry.",
      "baseCommand": [
        "taf-cufflinks",
        "--"
      ],
      "inputs": [
        {
          "id": "output_dir",
          "label": "Output dir",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the default assembler and its result directory after the wrapper delimiter.\nValue: A writable directory name. Use a fresh relative name to collect the results.\nIf omitted: This shortcut needs an option before the alignment filename. Use the explicit cufflinks entry to rely on the native output directory.\nConditions: A bare filename in command mode is interpreted as the executable.\nExample: Choose assembly.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "alignment",
          "label": "Aligned fragments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 201,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a named alignment file.\nValue: A coordinate-sorted SAM or BAM file. Spliced alignments normally carry XS strand information.\nIf omitted: Required for assembly or single-file quantification.\nConditions: The native SAM reader could not open the literal '-' on a finite input stream.\nExample: a1.bam"
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Native diagnostic log",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Job result files",
          "doc": "Read transcripts.gtf for models and their transcript-level FPKM attributes. Read genes.fpkm_tracking and isoforms.fpkm_tracking for tracking_id, FPKM, bounds and status. skipped.gtf records skipped loci. In default mode these files go to the working directory.",
          "outputBinding": {
            "glob": [
              "transcripts.gtf",
              "*/transcripts.gtf",
              "skipped.gtf",
              "*/skipped.gtf",
              "*.fpkm_tracking",
              "*/*.fpkm_tracking"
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
          "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The shortcut models default de novo assembly with a named output directory. Select the explicit cufflinks entry for reference-only, guided and advanced tasks."
        ],
        "missingOutputs": [
          "Relative paths in the working directory and immediate child result directories are collected by the documented name patterns. Nested/external paths, auxiliary indexes, per-input maps outside the work directory, and merge temporary files require manual inspection."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Default route with an option after --; assembly file outputs in the indexed image."
          ],
          "evidence": "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/default-assembly"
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
            "key": "inputs",
            "label": "Default assembly inputs",
            "inputs": [
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "assemble",
            "label": "Assemble an alignment file",
            "doc": "After the wrapper delimiter, start with --output-dir so that the launcher dispatches to cufflinks. Give a coordinate-sorted SAM or BAM. Read transcripts.gtf and the FPKM tracking files in that output directory. For the full set of assembly options select the explicit cufflinks entry.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              }
            ],
            "common": [
              {
                "input": "output_dir"
              },
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "After the wrapper delimiter, start with --output-dir so that the launcher dispatches to cufflinks. Give a coordinate-sorted SAM or BAM. Read transcripts.gtf and the FPKM tracking files in that output directory. For the full set of assembly options select the explicit cufflinks entry.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "assembly"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "a1.sam"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_dir"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "output_dir"
                      },
                      "value": ""
                    }
                  ]
                },
                "doc": "Supply a named result directory and a staged alignment file for this default-command route.",
                "evidence": [
                  "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/host-01/docker-end-options"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/native-03/runs/default-assembly"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Most data runs place results in named files. The merge version query prints its own identifier on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Native usage and progress are written to stderr. A no-argument screen usually returns status 1. Read this stream alongside the process exit and the result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          },
          {
            "key": "files",
            "label": "Inspect the result files",
            "doc": "Read transcripts.gtf for models and their transcript-level FPKM attributes. Read genes.fpkm_tracking and isoforms.fpkm_tracking for tracking_id, FPKM, bounds and status. skipped.gtf records skipped loci. In default mode these files go to the working directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/source/package/docs/help.md",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/image-03/result.json",
              "logs/bio/tools/cufflinks/2.2.1-r3/rev-1/upstream-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "After the wrapper delimiter, start with --output-dir so that the launcher dispatches to cufflinks. Give a coordinate-sorted SAM or BAM. Read transcripts.gtf and the FPKM tracking files in that output directory. For the full set of assembly options select the explicit cufflinks entry."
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
