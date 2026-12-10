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
  "taffish:entryBasis": "The tagged wrapper handles host help, packaging identity and compilation. Its upstream binary cellsnp-lite owns the counting and genotyping options. The fixed source and runtime are 1.2.4, linked to HTSlib 1.24.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cellsnp-lite",
    "name": "cellsnp-lite",
    "version": "1.2.4-r1",
    "command": "taf-cellsnp-lite"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a cellsnp-lite task",
      "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information.",
      "baseCommand": [
        "taf-cellsnp-lite",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information.",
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
          "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compile diagnostics appear on stderr."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The exact tagged host launcher produced the linked response."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#cellsnp-lite"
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
            "label": "Choose a cellsnp-lite task",
            "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information.",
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
                "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information.",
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
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the host's usage. Select cellsnp-lite to count candidate SNPs or discover sites, by barcode or by alignment file, and optionally obtain genotypes. Choose packaging version or compilation for host information.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compile diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-help/stdout"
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
      "label": "Identify the installed packaging revision",
      "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query.",
      "baseCommand": [
        "taf-cellsnp-lite",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query.",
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
          "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compile diagnostics appear on stderr."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The exact tagged host launcher produced the linked response."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-version/stdout"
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
            "label": "Identify the installed packaging revision",
            "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query.",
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
                "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query.",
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
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the TAFFISH wrapping version and repository to stdout. To see the native and linked HTSlib versions, use the native version query.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compile diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/host-version/stdout"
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
      "label": "Preview the default launcher script",
      "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V.",
      "baseCommand": [
        "taf-cellsnp-lite",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V.",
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
          "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host or compile diagnostics appear on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form previews the default invocation. Additional native arguments can be previewed with the tagged launcher in a terminal."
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
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "The exact tagged host launcher produced the linked response."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/docker-default/stdout"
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
            "label": "Preview the default launcher script",
            "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V.",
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
                "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V.",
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
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the default compiled script to stdout. For a particular invocation, append its arguments after --compile in the terminal, for example --compile cellsnp-lite -V.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host or compile diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/host-01/docker-default/stdout"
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
      "id": "#cellsnp-lite",
      "class": "CommandLineTool",
      "label": "Count alleles or genotype cells and samples",
      "doc": "Choose candidate fetch (-R), chromosome-wise streaming of candidates (-T), or discovery across chromosomes. In each case choose cell barcodes or one column per input alignment. Use a fresh writable output directory. Files and their indexes must be readable by the wrapper's container.",
      "baseCommand": [
        "taf-cellsnp-lite",
        "cellsnp-lite"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-h"
          },
          "doc": "Purpose: Print the compiled program's option summary and exit.\nValue: Switch without a value. Accepted spellings are -h, --help.\nIf omitted: Proceed to the analysis or another query.\nConditions: Use the native entry so the host launcher forwards it.\nExample: Enable -h.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read the native version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-V"
          },
          "doc": "Purpose: Print the cellsnp-lite and linked HTSlib versions.\nValue: Switch without a value. Accepted spellings are -V, --version.\nIf omitted: Continue with the other options.\nConditions: Use this entry to identify the running binary.\nExample: Enable -V to see 1.2.4 and HTSlib 1.24.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V",
            "long": "--version"
          }
        },
        {
          "id": "alignment",
          "label": "Stage one alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read coordinate-sorted alignments from one BAM or CRAM.\nValue: One alignment file and its index. The form can stage BAI or CSI for BAM and CRAI for CRAM, with the index suffix appended to the full name or replacing its final extension. Accepted spellings are -s, --samFile, --samfile.\nIf omitted: Use the comma-separated paths or file-of-paths field.\nConditions: Every counting mode loads an index, including streaming -T. Stage the alignment, its matching index and any required CRAM reference where the wrapper container can read them. A comma in the filename is a delimiter.\nExample: Choose tiny.bam with tiny.bam.bai in the same source directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--samFile"
          },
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
          "id": "alignment_paths",
          "label": "Read several visible alignments",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass ordered alignment paths together as one native -s value.\nValue: A single comma-delimited string of BAM or CRAM paths. Each path must be visible inside the container with its own index. Accepted spellings are -s, --samFile, --samfile.\nIf omitted: Use one staged alignment or a file of paths.\nConditions: Native parsing has no quoting for a comma inside a filename. The text field does not stage files. Sample IDs follow this order.\nExample: Use /data/well1.bam,/data/well2.bam when both files and their indexes are mounted there.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--samFile"
          }
        },
        {
          "id": "alignment_list",
          "label": "Read alignment paths from a manifest",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-S",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load one alignment path per line, in file order.\nValue: A text file. List one container-visible BAM or CRAM with an adjacent index on each line. Accepted spellings are -S, --samFileList, --samfilelist.\nIf omitted: Use one of the direct -s inputs.\nConditions: Relative names are read from the process working directory. Staging the manifest alone cannot stage the alignments named inside it.\nExample: Choose files.lst containing /data/well1.bam and /data/well2.bam on separate lines.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S",
            "long": "--samFileList"
          }
        },
        {
          "id": "out_dir",
          "label": "Choose the output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-O",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create or reuse the directory that receives the matrices, VCF and column names.\nValue: A writable path with an existing parent. Prefer a fresh single-component relative name for CWL collection. Accepted spellings are -O, --outDir, --outdir.\nIf omitted: A counting run exits with an error.\nConditions: The binary creates one directory level. Existing current filenames can be truncated before inputs are fully read. Files from earlier options can survive. Use a new directory for each analysis.\nExample: Use counts so cellSNP.base.vcf and its matrices land in counts/.",
          "taffish:cli": {
            "origin": "local",
            "short": "-O",
            "long": "--outDir"
          }
        },
        {
          "id": "regions",
          "label": "Fetch individual candidate positions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Visit each candidate locus through the alignment index.\nValue: One plain or BGZF VCF of candidate single-base sites. Supply contig, position and alleles for quantitative interpretation. Accepted spellings are -R, --regionsVCF, --regionsvcf.\nIf omitted: Use streaming targets or discover sites on the selected chromosomes.\nConditions: The candidate VCF is read without a tabix index. An explicit VCF supersedes the chromosome list. When both -R and -T occur, the last one selects the list and algorithm.\nExample: Choose variants.vcf containing the fixture site chr1:10 A/G.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R",
            "long": "--regionsVCF"
          }
        },
        {
          "id": "targets",
          "label": "Stream over candidate positions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-T",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Traverse alignments by chromosome and count positions named by this candidate VCF.\nValue: One VCF of single-base candidates, plain or BGZF. Accepted spellings are -T, --targetsVCF, --targetsvcf.\nIf omitted: Use indexed candidate fetch or chromosome discovery.\nConditions: The candidate VCF itself can be read without tabix. This implementation opens an alignment index for -T. Missing indexes leave partially written outputs. If -R and -T are both supplied the final option wins.\nExample: Choose variants.vcf.gz for the streaming count.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--targetsVCF"
          }
        },
        {
          "id": "barcodes",
          "label": "Group observations by cell barcode",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep observations whose cell tag matches a listed barcode and allocate matrix columns to those barcodes.\nValue: One plain text barcode per line, with its exact suffix and case. The program sorts these labels lexically. Accepted spellings are -b, --barcodeFile, --barcodefile.\nIf omitted: Use sample IDs or explicitly disable the cell tag to generate sample names.\nConditions: Use a working two-character cell tag. Barcode and sample-ID inputs cannot be combined. A nonmatching barcode can yield a successful empty result.\nExample: Choose barcodes.tsv containing CELL1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--barcodeFile"
          }
        },
        {
          "id": "sample_list",
          "label": "Read one sample label per line",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign names to alignment files by their order in a text list.\nValue: A text file with exactly one sample ID per alignment, in alignment order. Accepted spellings are -i, --sampleList, --samplelist.\nIf omitted: Use inline IDs or disable the cell tag to generate names.\nConditions: Supplying IDs disables grouping by cell tag. Use distinct IDs and omit the barcode file and inline IDs.\nExample: Choose ids.txt with well-Z then well-A for two ordered files.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--sampleList"
          }
        },
        {
          "id": "sample_ids",
          "label": "Supply sample labels inline",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-I",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name output columns according to the order of the input alignment files.\nValue: One comma-separated string without empty elements or extra spaces. Text before the first comma names the first file. Accepted spellings are -I, --sampleIDs, --sampleids.\nIf omitted: Use a sample list, barcode file, or --cellTAG None for generated names.\nConditions: The ID count must equal the file count. Supplying IDs disables cell-tag grouping. Omit the barcode and ID files.\nExample: Use well-Z,well-A for two inputs, or well-X for one.",
          "taffish:cli": {
            "origin": "local",
            "short": "-I",
            "long": "--sampleIDs"
          }
        },
        {
          "id": "threads",
          "label": "Choose the number of threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-p"
          },
          "doc": "Purpose: Set the requested number of computational threads.\nValue: An integer thread count. Use at least one for the documented tasks. Accepted spellings are -p, --nproc.\nIf omitted: The native default is one.\nConditions: Available inputs, open-file limits and contig count can limit the effective parallel work.\nExample: Use 2 to request two threads.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--nproc"
          }
        },
        {
          "id": "reference",
          "label": "Provide a reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 13,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use genomic reference bases during discovery or when a candidate lacks a usable REF. Provide a matching sequence for reference-dependent CRAM.\nValue: A reference FASTA with a readable matching .fai beside it. Accepted spellings are -f, --refseq.\nIf omitted: For discovery the program infers REF from the observed bases when no genomic reference is supplied. CRAM decoding also needs access to its encoded reference.\nConditions: Sequence names, assembly and lengths must agree with the inputs. The profile stages the adjacent .fai.\nExample: Choose reference.fa and its reference.fa.fai.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--refseq"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": true
            }
          ]
        },
        {
          "id": "chromosomes",
          "label": "Select discovery chromosomes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--chrom",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit chromosome discovery to the named reference sequences.\nValue: A single comma-delimited string of contig names from the alignment header.\nIf omitted: Discovery starts with numeric names 1 through 22.\nConditions: An explicit candidate VCF replaces this selection. Supply the actual contigs for other organisms or assemblies.\nExample: Use chr1 for the supplied synthetic reference, or chr1,chr2 for a two-contig query.",
          "taffish:cli": {
            "origin": "local",
            "long": "--chrom"
          }
        },
        {
          "id": "cell_tag",
          "label": "Locate or disable the barcode tag",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--cellTAG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the BAM auxiliary tag used for cell barcode grouping, or disable that grouping.\nValue: A two-character string-valued SAM tag, or the case-sensitive disable spellings None and none. Accepted spellings are --cellTAG, --celltag.\nIf omitted: The native default is CB. Supplying sample IDs disables it.\nConditions: An active tag needs a barcode list. With the tag disabled and no IDs, columns are named Sample_0, Sample_1 and so on. Do not supply a barcode list when the tag is disabled.\nExample: Use CB for a barcode file or None for automatically named bulk samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cellTAG"
          }
        },
        {
          "id": "umi_tag",
          "label": "Choose molecule or read counting",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--UMItag",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Deduplicate a UMI within each group and site, or count reads directly.\nValue: Auto selects UB in barcode mode and disables UMI filtering in sample mode. None or none disables it explicitly. An active custom two-character tag must carry a string. Accepted spellings are --UMItag, --umitag.\nIf omitted: Auto is the native default.\nConditions: Within one group and site the first accepted observation of a UMI contributes its base. Later observations of that UMI are skipped, including across files pooled by barcode. A missing active UMI tag excludes the read.\nExample: Use None to count reads from barcode-selected cells.",
          "taffish:cli": {
            "origin": "local",
            "long": "--UMItag"
          }
        },
        {
          "id": "min_count",
          "label": "Set the minimum pooled count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--minCOUNT"
          },
          "doc": "Purpose: Remove sites with fewer passing read or UMI observations summed across all groups and the five base categories.\nValue: An integer number of observations per site. Equality passes. Accepted spellings are --minCOUNT, --minCount, --mincount.\nIf omitted: The native threshold is 20.\nConditions: AD and DP in the VCF use the declared alleles. Total count includes OTH. The four-read fixture has no passing site at the default.\nExample: Set 1 when exercising the four-read fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minCOUNT"
          }
        },
        {
          "id": "min_maf",
          "label": "Filter by the second most abundant base",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--minMAF"
          },
          "doc": "Purpose: Require the second largest pooled base count to reach this fraction of all observed bases, before the candidate REF and ALT are applied.\nValue: A fraction. Equality passes. Above 0.5 a site with positive total depth cannot pass. Accepted spellings are --minMAF, --minMaf, --minmaf.\nIf omitted: The native threshold is 0.\nConditions: The VCF's AD/DP can be zero at a retained site. With two A and two G observations and an A/T candidate, 0.4 passes and the VCF gives AD=0, DP=2, OTH=2.\nExample: Use 0.1 in a small discovery job to exclude positions with only one observed base.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minMAF"
          }
        },
        {
          "id": "doublet",
          "label": "Include doublet likelihoods",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--doubletGL"
          },
          "doc": "Purpose: Append two mixed-genotype likelihoods to the three single-genotype PL values.\nValue: Switch without a value. Accepted spellings are --doubletGL, --doubletGl, --doubletgl.\nIf omitted: Genotyping writes three PL entries.\nConditions: Only --genotype writes the per-group genotype VCF. GT is selected among the three diploid states. With five likelihoods the header still declares PL as Number=G, which matters for readers that expect three values at a biallelic diploid site. Without genotyping this switch produces no extra file.\nExample: Enable --doubletGL with --genotype to see five PL entries per covered group.",
          "taffish:cli": {
            "origin": "local",
            "long": "--doubletGL"
          }
        },
        {
          "id": "min_len",
          "label": "Filter by mapped read length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--minLEN"
          },
          "doc": "Purpose: Discard alignments whose mapped segment is shorter than the chosen number of bases.\nValue: An integer base count on aligned CIGAR match/equal/mismatch operations. Accepted spellings are --minLEN, --minLen, --minlen.\nIf omitted: The native minimum is 30 bases.\nConditions: Equality passes. Clipped sequence does not add to the mapped length.\nExample: Use 30 for the fixture's 30M alignments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minLEN"
          }
        },
        {
          "id": "min_mapq",
          "label": "Filter by mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--minMAPQ"
          },
          "doc": "Purpose: Skip reads whose alignment MAPQ is below the requested score.\nValue: An integer alignment MAPQ threshold. Accepted spellings are --minMAPQ, --minMapq, --minmapq.\nIf omitted: The native minimum is 20.\nConditions: This is the read alignment quality. Per-base qualities contribute separately to genotype likelihoods.\nExample: Use 20 to retain a fixture read with MAPQ 60.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minMAPQ"
          }
        },
        {
          "id": "genotype",
          "label": "Write genotypes for each group",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--genotype"
          },
          "doc": "Purpose: Add a cells VCF with per-group GT, AD, DP, OTH, PL and ALL values.\nValue: Switch without a value.\nIf omitted: Write counts, the base VCF and the sample column list.\nConditions: Read genotype columns in cellSNP.samples.tsv order. Groups without observations can have missing genotype fields.\nExample: Enable --genotype to write cellSNP.cells.vcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genotype"
          }
        },
        {
          "id": "gzip",
          "label": "Compress the VCF outputs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--gzip"
          },
          "doc": "Purpose: Write BGZF-compressed base VCF and any genotype VCF with .gz suffixes.\nValue: Switch without a value.\nIf omitted: Write plain VCF.\nConditions: The MatrixMarket files and the sample list remain plain text. A previous VCF of the other compression type can remain in a reused directory.\nExample: Enable --gzip and inspect cellSNP.base.vcf.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gzip"
          }
        },
        {
          "id": "print_skip",
          "label": "Explain skipped VCF records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--printSkipSNPs"
          },
          "doc": "Purpose: Print per-record reasons while reading unsupported input VCF variants.\nValue: Switch without a value. Accepted spellings are --printSkipSNPs, --printskipsnps.\nIf omitted: Omit these per-record loading warnings.\nConditions: Applies to candidate loading. It does not enumerate all sites removed by depth or frequency filtering.\nExample: Enable --printSkipSNPs on a mixed panel to locate a multi-allelic or length-changing record in stderr.",
          "taffish:cli": {
            "origin": "local",
            "long": "--printSkipSNPs"
          }
        },
        {
          "id": "incl_flag",
          "label": "Require a SAM flag match",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--inclFLAG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain alignments with at least one selected bit set when the mask is nonzero.\nValue: A SAM flag mask written as an integer string or comma-separated HTSlib flag names. Accepted spellings are --inclFLAG, --inclflag.\nIf omitted: The required mask is zero.\nConditions: Reads must also pass exclusion, pairing, length and MAPQ filters.\nExample: Use PAIRED,REVERSE to accept at least one of those two flags.",
          "taffish:cli": {
            "origin": "local",
            "long": "--inclFLAG"
          }
        },
        {
          "id": "excl_flag",
          "label": "Exclude a SAM flag match",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--exclFLAG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard an alignment when any bit in this mask is set.\nValue: A numeric mask string or comma-separated HTSlib flag names. Accepted spellings are --exclFLAG, --exclflag.\nIf omitted: The native mask is 772 with UMIs (UNMAP,SECONDARY,QCFAIL) and 1796 without UMIs (also DUP).\nConditions: An explicit mask replaces the mode-dependent default. Pairing, inclusion, MAPQ and length checks still apply.\nExample: Use UNMAP,SECONDARY,QCFAIL to set the UMI-mode mask explicitly.",
          "taffish:cli": {
            "origin": "local",
            "long": "--exclFLAG"
          }
        },
        {
          "id": "orphan",
          "label": "Include anomalously paired reads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--countORPHAN"
          },
          "doc": "Purpose: Allow paired reads without the proper-pair bit to pass this particular filter.\nValue: Switch without a value. Accepted spellings are --countORPHAN, --countorphan.\nIf omitted: Skip paired alignments that lack the proper-pair bit.\nConditions: Other read filters remain active. Unpaired alignments are not anomalously paired by this check.\nExample: Enable --countORPHAN to include qualifying anomalously paired reads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--countORPHAN"
          }
        },
        {
          "id": "max_depth",
          "label": "Cap reads per site and input file",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--maxDEPTH"
          },
          "doc": "Purpose: Bound the depth processed at an individual position for each input.\nValue: An integer. Zero requests the largest supported integer depth. Accepted spellings are --maxDEPTH, --maxDepth, --maxdepth.\nIf omitted: The native default 0 is promoted to 2147483647 on the tested release.\nConditions: A low cap changes the observed allele depths. In the ordered four-read fetch fixture a cap of one retained a single REF observation.\nExample: Use 0 to request the native uncapped setting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxDEPTH"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Help and version print on stdout. Successful counting runs on the fixture wrote zero stdout bytes.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "site_vcfs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Site vcfs",
          "doc": "Collect the listed native filenames from the working directory or one immediate subdirectory. Check the exit code and use a fresh directory.",
          "outputBinding": {
            "glob": [
              "cellSNP.base.vcf",
              "*/cellSNP.base.vcf",
              "cellSNP.base.vcf.gz",
              "*/cellSNP.base.vcf.gz"
            ]
          }
        },
        {
          "id": "matrix_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Matrix files",
          "doc": "Collect the listed native filenames from the working directory or one immediate subdirectory. Check the exit code and use a fresh directory.",
          "outputBinding": {
            "glob": [
              "cellSNP.tag.AD.mtx",
              "*/cellSNP.tag.AD.mtx",
              "cellSNP.tag.DP.mtx",
              "*/cellSNP.tag.DP.mtx",
              "cellSNP.tag.OTH.mtx",
              "*/cellSNP.tag.OTH.mtx"
            ]
          }
        },
        {
          "id": "column_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Column files",
          "doc": "Collect the listed native filenames from the working directory or one immediate subdirectory. Check the exit code and use a fresh directory.",
          "outputBinding": {
            "glob": [
              "cellSNP.samples.tsv",
              "*/cellSNP.samples.tsv"
            ]
          }
        },
        {
          "id": "genotype_vcfs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Genotype vcfs",
          "doc": "Collect the listed native filenames from the working directory or one immediate subdirectory. Check the exit code and use a fresh directory.",
          "outputBinding": {
            "glob": [
              "cellSNP.cells.vcf",
              "*/cellSNP.cells.vcf",
              "cellSNP.cells.vcf.gz",
              "*/cellSNP.cells.vcf.gz"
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
          "doc": "Help and version print on stdout. Successful counting runs on the fixture wrote zero stdout bytes."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, selected mode, read or index errors, skip messages and timing use stderr. Inspect the exit status before interpreting generated files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Hidden, external or deeper nested output directories require manual retrieval. Stderr stays in the runner log. A header-only partial result from a failed run is unusable."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-25",
          "scope": [
            "Fixed ARM64 binary on four synthetic reads. All three site-selection modes, grouping, CRAM, filtering, output files, expected failures and directory reuse were checked against original results."
          ],
          "evidence": "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "alignment_paths"
              },
              {
                "input": "alignment_list"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "regions"
              },
              {
                "input": "targets"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "sample_list"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "threads"
              },
              {
                "input": "reference"
              },
              {
                "input": "chromosomes"
              },
              {
                "input": "cell_tag"
              },
              {
                "input": "umi_tag"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "doublet"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "print_skip"
              },
              {
                "input": "incl_flag"
              },
              {
                "input": "excl_flag"
              },
              {
                "input": "orphan"
              },
              {
                "input": "max_depth"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "input-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "alignment"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_paths"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "alignment_paths"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "alignment_list"
                  }
                }
              ]
            },
            "doc": "A count needs an alignment or a path list.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "output-location",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out_dir"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": ""
                  }
                }
              ]
            },
            "doc": "Supply the output directory for any counting task.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "grouping",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "barcodes"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sample_ids"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "sample_ids"
                        },
                        "value": ""
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "sample_list"
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cell_tag"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cell_tag"
                          },
                          "value": "None"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cell_tag"
                          },
                          "value": "none"
                        }
                      ]
                    }
                  ]
                }
              ]
            },
            "doc": "Supply barcodes, sample labels, or explicitly disable the cell tag to generate names.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "one-alignment-source",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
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
                          "input": "alignment_paths"
                        }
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
                          "input": "alignment"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_list"
                        }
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
                          "input": "alignment_paths"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "alignment_list"
                        }
                      }
                    ]
                  }
                }
              ]
            },
            "doc": "Use one form of alignment input. The native -s and -S modes are alternatives. The single-file and text -s fields are two interfaces to the same option.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "one-source-of-ids",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "sample_ids"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "sample_list"
                    }
                  }
                ]
              }
            },
            "doc": "Supply inline sample IDs or a file of IDs.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "barcode-or-samples",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "barcodes"
                    }
                  },
                  {
                    "op": "any",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "sample_ids"
                        }
                      },
                      {
                        "op": "defined",
                        "ref": {
                          "input": "sample_list"
                        }
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select either barcode columns or per-alignment sample columns.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          },
          {
            "key": "active-barcode-tag",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "barcodes"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "cell_tag"
                    }
                  },
                  {
                    "op": "any",
                    "args": [
                      {
                        "op": "eq",
                        "ref": {
                          "input": "cell_tag"
                        },
                        "value": "None"
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "cell_tag"
                        },
                        "value": "none"
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "A barcode file requires an active cell tag.",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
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
            }
          }
        ],
        "scenarios": [
          {
            "key": "native-help",
            "label": "Read the compiled CLI help",
            "doc": "Print the native option list on stdout. No data input is needed.",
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
                "doc": "Print the native option list on stdout. No data input is needed.",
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
                "key": "select-native-help",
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
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "native-version",
            "label": "Read the binary and HTSlib versions",
            "doc": "Print the executable and HTSlib versions on stdout. No data input is needed.",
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
                "doc": "Print the executable and HTSlib versions on stdout. No data input is needed.",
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
                "key": "select-native-version",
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
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "cell-fetch",
            "label": "Fetch candidate positions by cell barcode",
            "doc": "Fetch each single-base record in the supplied VCF from the indexed alignment. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "regions"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "cell_tag"
              },
              {
                "input": "umi_tag"
              },
              {
                "input": "min_len"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "incl_flag"
              },
              {
                "input": "excl_flag"
              },
              {
                "input": "orphan"
              },
              {
                "input": "max_depth"
              },
              {
                "input": "print_skip"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "targets"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Fetch each single-base record in the supplied VCF from the indexed alignment. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              },
              {
                "key": "read-filter",
                "doc": "Count qualifying reads from a barcode, use both alignment masks and include anomalous pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "cell_tag"
                    },
                    "value": "CB"
                  },
                  {
                    "ref": {
                      "input": "umi_tag"
                    },
                    "value": "None"
                  },
                  {
                    "ref": {
                      "input": "min_len"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "incl_flag"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "excl_flag"
                    },
                    "value": "UNMAP,SECONDARY,QCFAIL"
                  },
                  {
                    "ref": {
                      "input": "orphan"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "max_depth"
                    },
                    "value": 0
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
                "key": "skipped",
                "doc": "Read per-record warnings for a panel with an indel and a multiallelic entry and inspect the retained base VCF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "mixed.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "print_skip"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cell-fetch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "barcodes"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "regions"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "targets"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "cell-stream",
            "label": "Stream over candidate positions by cell barcode",
            "doc": "Stream over the chromosomes named by a candidate VCF. The tagged implementation still loads the alignment index. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "targets"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "doublet"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "targets"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stream over the chromosomes named by a candidate VCF. The tagged implementation still loads the alignment index. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              },
              {
                "key": "doublet-genotypes",
                "doc": "Generate a BGZF genotype VCF and inspect the five PL values.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "genotype"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "doublet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gzip"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cell-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "barcodes"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "targets"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "regions"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "sample-fetch",
            "label": "Fetch candidate positions by named sample",
            "doc": "Fetch each single-base record in the supplied VCF from the indexed alignment. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "regions"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "targets"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Fetch each single-base record in the supplied VCF from the indexed alignment. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-fetch",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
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
                            "input": "sample_ids"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "sample_ids"
                            },
                            "value": ""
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
                            "input": "regions"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "targets"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "sample-stream",
            "label": "Stream over candidate positions by named sample",
            "doc": "Stream over the chromosomes named by a candidate VCF. The tagged implementation still loads the alignment index. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "targets"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "reference"
              },
              {
                "input": "umi_tag"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "targets"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stream over the chromosomes named by a candidate VCF. The tagged implementation still loads the alignment index. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              },
              {
                "key": "cram",
                "doc": "Stage the CRAM, its CRAI, a matching FASTA and FAI, and the VCF. Summarize the retained site in the named sample.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.cram"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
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
                      "input": "umi_tag"
                    },
                    "value": "None"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-stream",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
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
                            "input": "sample_ids"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "sample_ids"
                            },
                            "value": ""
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
                            "input": "targets"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "regions"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "cell-discover",
            "label": "Discover sites on named chromosomes by cell barcode",
            "doc": "Scan named chromosomes without a supplied VCF. To measure genomic REF in discovery, also supply a matching FASTA and index. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "chromosomes"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "regions"
              },
              {
                "input": "targets"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "chromosomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Scan named chromosomes without a supplied VCF. To measure genomic REF in discovery, also supply a matching FASTA and index. Supply one barcode file matching CB (or choose a different active tag). Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": "chr1"
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "barcodes"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcodes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": "chr1"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cell-discover",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "barcodes"
                      }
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
                                "input": "chromosomes"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "chromosomes"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "regions"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "targets"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "sample-discover",
            "label": "Discover sites on named chromosomes by named sample",
            "doc": "Scan named chromosomes without a supplied VCF. To measure genomic REF in discovery, also supply a matching FASTA and index. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "chromosomes"
              },
              {
                "input": "genotype"
              },
              {
                "input": "gzip"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "threads"
              },
              {
                "input": "reference"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "regions"
              },
              {
                "input": "targets"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "chromosomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Scan named chromosomes without a supplied VCF. To measure genomic REF in discovery, also supply a matching FASTA and index. Supply one sample ID per input file in order. Use a fresh output directory. The native default of 20 pooled observations yields no rows on the tiny fixture. The supplemental example lowers it to retain its site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": "chr1"
                  }
                ]
              },
              {
                "key": "four-reads",
                "doc": "Retain the four-read fixture site and inspect the base VCF and matching sparse row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": "chr1"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              },
              {
                "key": "genomic-reference",
                "doc": "Use the base in the staged FASTA as genomic REF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-X"
                  },
                  {
                    "ref": {
                      "input": "chromosomes"
                    },
                    "value": "chr1"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample-discover",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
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
                            "input": "sample_ids"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "sample_ids"
                            },
                            "value": ""
                          }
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
                                "input": "chromosomes"
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "eq",
                                "ref": {
                                  "input": "chromosomes"
                                },
                                "value": ""
                              }
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "regions"
                            }
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "targets"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir",
              "genotypes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "automatic-sample-names",
            "label": "Generate column names from alignment order",
            "doc": "Disable the cell tag and omit barcodes and IDs. The first alignment's column is Sample_0. Fetch the supplied panel and inspect the column list.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "regions"
              },
              {
                "input": "cell_tag"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "targets"
              },
              {
                "input": "barcodes"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "sample_list"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "regions"
              },
              {
                "input": "cell_tag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Disable the cell tag and omit barcodes and IDs. The first alignment's column is Sample_0. Fetch the supplied panel and inspect the column list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "cell_tag"
                    },
                    "value": "None"
                  }
                ]
              },
              {
                "key": "retained",
                "doc": "Retain the tiny site under Sample_0.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "cell_tag"
                    },
                    "value": "None"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-automatic-sample-names",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "regions"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "targets"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cell_tag"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cell_tag"
                          },
                          "value": "None"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "cell_tag"
                          },
                          "value": "none"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "barcodes"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_ids"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "sample_list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "paired-lists",
            "label": "Count from alignment and sample manifests",
            "doc": "Pass one ordered list of absolute container-visible alignment paths (with their indexes) and a second list of IDs of equal length. Stage the lists and candidate VCF. Set up the path mounts before running. Results use the ID file's order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_list"
              },
              {
                "input": "sample_list"
              },
              {
                "input": "targets"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "alignment_list"
              },
              {
                "input": "sample_list"
              },
              {
                "input": "targets"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass one ordered list of absolute container-visible alignment paths (with their indexes) and a second list of IDs of equal length. Stage the lists and candidate VCF. Set up the path mounts before running. Results use the ID file's order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "files.lst"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  }
                ]
              },
              {
                "key": "retained",
                "doc": "Read both listed fixture alignments and compare the two output columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "files.lst"
                    }
                  },
                  {
                    "ref": {
                      "input": "sample_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "targets"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paired-lists",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment_list"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sample_list"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "targets"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "regions"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "ordered-paths",
            "label": "Count multiple visible alignment paths in order",
            "doc": "Supply one comma-delimited path value and equally many ordered sample IDs. Each named file and index must already be readable inside the wrapper. This example counts the release's synthetic alignment twice as two explicitly labelled columns to show their order. Use the corresponding distinct paths for actual samples.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_paths"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "regions"
              },
              {
                "input": "out_dir"
              },
              {
                "input": "min_count"
              },
              {
                "input": "min_maf"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "targets"
              }
            ],
            "common": [
              {
                "input": "alignment_paths"
              },
              {
                "input": "sample_ids"
              },
              {
                "input": "regions"
              },
              {
                "input": "out_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one comma-delimited path value and equally many ordered sample IDs. Each named file and index must already be readable inside the wrapper. This example counts the release's synthetic alignment twice as two explicitly labelled columns to show their order. Use the corresponding distinct paths for actual samples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_paths"
                    },
                    "value": "/opt/cellsnp-lite/share/testdata/tiny.bam,/opt/cellsnp-lite/share/testdata/tiny.bam"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-Z,well-A"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  }
                ]
              },
              {
                "key": "retained",
                "doc": "Get two distinct labelled columns from the deliberately repeated fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_paths"
                    },
                    "value": "/opt/cellsnp-lite/share/testdata/tiny.bam,/opt/cellsnp-lite/share/testdata/tiny.bam"
                  },
                  {
                    "ref": {
                      "input": "sample_ids"
                    },
                    "value": "well-Z,well-A"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": {
                      "class": "File",
                      "location": "variants.vcf"
                    }
                  },
                  {
                    "ref": {
                      "input": "out_dir"
                    },
                    "value": "counts"
                  },
                  {
                    "ref": {
                      "input": "min_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_maf"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ordered-paths",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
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
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "alignment_paths"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "alignment_paths"
                            },
                            "value": ""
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
                            "input": "sample_ids"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "sample_ids"
                            },
                            "value": ""
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "regions"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "targets"
                        }
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "out_dir"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "out_dir"
                            },
                            "value": ""
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "sites",
              "columns",
              "matrices",
              "outdir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Help and version print on stdout. Successful counting runs on the fixture wrote zero stdout bytes.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, selected mode, read or index errors, skip messages and timing use stderr. Inspect the exit status before interpreting generated files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "sites",
            "label": "Retained SNP rows",
            "doc": "cellSNP.base.vcf or .vcf.gz gives the actual row identity and pooled AD, DP and OTH for each retained site. The fixed VCF header lists 1–22, X and Y even when a record uses chr1. Read CHROM and POS in records against the input assembly.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "columns",
            "label": "Matrix column order",
            "doc": "cellSNP.samples.tsv has one label per matrix column. Barcode mode sorts labels. Sample mode preserves alignment order.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "matrices",
            "label": "Read or UMI count matrices",
            "doc": "Read cellSNP.tag.AD.mtx (ALT), .DP.mtx (REF plus ALT) and .OTH.mtx (other bases). These are plain MatrixMarket coordinate/integer files. Rows follow the base VCF, columns follow samples.tsv, stored coordinates start at one and missing entries are zero. An empty completed run has a matrix size line with zero rows.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ]
          },
          {
            "key": "genotypes",
            "label": "Per-group genotype VCF",
            "doc": "cellSNP.cells.vcf or .vcf.gz contains GT:AD:DP:OTH:PL:ALL. ALL lists A,C,G,T,N. With --doubletGL the three single-genotype likelihoods are followed by two mixture likelihoods, while GT still chooses among three states.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genotype"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "genotype"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "outdir",
            "label": "Output and reuse effects",
            "doc": "Files are written under -O. Some failures create headers before the first retained site. In a reused directory stale plain or compressed VCFs or a previous genotype VCF can survive. Prefer a fresh directory. CWL collects standard names in the working directory and one immediate subdirectory.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/src/cellsnp.c",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/source/upstream/docs/main/manual.rst",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/cellsnp-lite/1.2.4-r1/rev-1/edges-01/result.json"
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
