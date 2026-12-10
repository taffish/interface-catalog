{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:app": {
    "repository": "https://github.com/taffish/ataqv",
    "name": "ataqv",
    "version": "1.3.1-r1",
    "command": "taf-ataqv"
  },
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "Native program inventory: Four published commands: ataqv, mkarv, srvarv, ataqv-viewer. All 46 public CLI inputs are inventoried. Excluded upstream pipeline/example scripts are not App entries. Python/runtime dependencies are not extra entry points. Repeated excluded-region flags deliberately have read-only guidance because the fixed profile cannot encode them safely. The graph also includes the TAFFISH launcher help, package version and compile-only query for 1.3.1-r1.",
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Measure ATAC-seq BAM quality",
      "doc": "Measure alignments from an existing duplicate-marked BAM, optionally by read group or nucleus barcode. This does not align, mark duplicates, call peaks or choose biological pass thresholds. Match reference names and assemblies. Keep original metrics JSON and the BAM/header/reference inputs for interpretation. Use the explicit executable after taf-ataqv. Wrapper --help/--version describe the App; native queries belong to each entry. String paths are backend-visible with no CWL staging. Prepare readable local resources and distinct writable outputs. Relative names resolve in the working directory. Prefix leading-dash paths with ./ or use absolute paths. The fixed word encoder preserves ordinary spaces/apostrophes but rejects NUL/CR/LF and unsupported shell transport characters. Standard CWL captures stdout in report.txt before execution: do not use that same resolved path or an alias as an input/output or place it inside a directory being replaced. Result cards do not collect named artifacts. Native images are linux/amd64 and linux/arm64. Fixed source, isolated Python probes, argv-only backend tests, packaged runtime and scientific acceptance are separate evidence; this revision does not claim real BAM/container/browser acceptance.",
      "baseCommand": [
        "taf-ataqv",
        "ataqv"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native usage",
          "doc": "Purpose: Print usage for this executable.\nValue: A no-value --help switch.\nIf omitted: Do not request usage; normal requirements apply.\nConditions: ataqv exits 1 after valid usage; Python helpers and ataqv-viewer exit 0. This is separate from wrapper help.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          },
          "inputBinding": {
            "position": -100,
            "prefix": "--help"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native version",
          "doc": "Purpose: Print the upstream version.\nValue: A no-value --version switch.\nIf omitted: Do not request version.\nConditions: ataqv 1.3.1 prints 1.3.1 and exits 1; mkarv prints it and exits 0.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          },
          "inputBinding": {
            "position": -99,
            "prefix": "--version"
          }
        },
        {
          "id": "organism",
          "type": [
            "null",
            "string"
          ],
          "label": "Autosome preset or custom label",
          "doc": "Purpose: Select which references count as autosomal.\nValue: human, mouse, rat, fly, worm or yeast; another nonempty label requires autosomal_reference_file.\nIf omitted: Required positional value for analysis.\nConditions: Presets accept both chr-prefixed and bare autosomes; human 1..22, mouse 1..19, rat 1..20; fly 2L,2R,3L,3R,4; worm I..V; yeast I..XVI. A custom list replaces the chosen preset, never adds to it.\nExample: human.",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "alignment",
          "type": [
            "null",
            "string"
          ],
          "label": "Prepared BAM",
          "doc": "Purpose: Read alignments with meaningful duplicate flags.\nValue: Existing local BAM with reference names matching all supplied resources.\nIf omitted: Required positional value for analysis.\nConditions: TSS requires a usable associated index and coordinate-compatible data. No BAM index is created. Counts are alignment records, not automatically unique fragments or cells. No stdin use is promised.\nExample: alignments/sample.markdup.bam.",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "peak_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Peak BED or auto",
          "doc": "Purpose: Measure overlaps against called peaks.\nValue: BED (gzip detected by content) or the literal auto.\nIf omitted: No peak calculations; zero/empty peak fields are not measured absence of enrichment.\nConditions: An explicit file is reused for every metric group. auto reads <metric-name>.peaks in cwd, including read-group/barcode-derived names; with no RG/name this is <BAM-basename>.peaks. Only autosomal, non-excluded peaks are retained.\nExample: peaks/sample.bed.gz.",
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--peak-file"
          },
          "inputBinding": {
            "prefix": "--peak-file",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "tss_file",
          "type": [
            "null",
            "string"
          ],
          "label": "TSS BED",
          "doc": "Purpose: Enable TSS coverage/enrichment.\nValue: Matching stranded BED of transcription starts; gzip accepted.\nIf omitted: No TSS calculation; do not interpret a missing/nonfinite field as an assay failure.\nConditions: Requires indexed BAM, matching autosomal names and usable nonzero flanks. BED6 supplies strand; excluded regions remove overlapping TSS. Near-start coordinates can underflow unsigned region arithmetic in this release; inspect skipped-region diagnostics and original BED/BAM.\nExample: references/tss.bed.gz.",
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--tss-file"
          },
          "inputBinding": {
            "prefix": "--tss-file",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "metrics_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Original metrics JSON",
          "doc": "Purpose: Choose the original structured QC output.\nValue: Writable JSON path; a .gz suffix enables compression.\nIf omitted: Omission or empty value writes <BAM-basename>.ataqv.json in cwd, e.g. sample.bam.ataqv.json, retaining .bam.\nConditions: Opened before alignment loading/organism validation, so existing files can be truncated even when analysis fails. Keep separate from all inputs and report.txt. This original outer array contains ataqv_version, timestamp and metrics.\nExample: results/sample.ataqv.json.gz.",
          "taffish:inputRole": "output-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--metrics-file"
          },
          "inputBinding": {
            "prefix": "--metrics-file",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "name",
          "type": [
            "null",
            "string"
          ],
          "label": "Fallback metric name",
          "doc": "Purpose: Label metrics when no RG supplies the name or read groups are ignored.\nValue: Single-line name, preferably a unique filename-safe token.\nIf omitted: Use the BAM basename including .bam.\nConditions: Active read groups use their IDs; barcode mode uses barcode or RG-barcode and does not become one group just because name is set. Names become .peaks/.problems and viewer data filenames; avoid slash, backslash, dot/dotdot names and cross-file collisions. The native program does not sanitize them.\nExample: sample_01.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--name"
          },
          "inputBinding": {
            "prefix": "--name",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "nucleus_barcode_tag",
          "type": [
            "null",
            "string"
          ],
          "label": "Single-nucleus BAM tag",
          "doc": "Purpose: Create metrics grouped by a barcode tag.\nValue: Two-character SAM tag whose values are string (Z) barcodes, e.g. CB.\nIf omitted: Do not enable barcode grouping.\nConditions: Missing barcodes become no_barcode. With RG handling, IDs are RG-barcode; with ignore_read_groups, barcode alone. This is grouping, not barcode validation, filtering or cell calling; names need filesystem-safe unique values.\nExample: CB.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--nucleus-barcode-tag"
          },
          "inputBinding": {
            "prefix": "--nucleus-barcode-tag",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "description",
          "type": [
            "null",
            "string"
          ],
          "label": "Experiment description",
          "doc": "Purpose: Attach experiment text to original metrics.\nValue: Single-line free text.\nIf omitted: Empty description.\nConditions: Metadata only; does not select reads or certify sample provenance.\nExample: ATAC sample one.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--description"
          },
          "inputBinding": {
            "prefix": "--description",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "library_description",
          "type": [
            "null",
            "string"
          ],
          "label": "Library description override",
          "doc": "Purpose: Set the description of header-derived libraries.\nValue: Single-line free text.\nIf omitted: Use each read group DS field when present; otherwise empty.\nConditions: Read groups created dynamically for unknown IDs/barcodes have default library metadata; do not assume this override fills every such record.\nExample: Bulk ATAC library.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--library-description"
          },
          "inputBinding": {
            "prefix": "--library-description",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "url",
          "type": [
            "null",
            "string"
          ],
          "label": "Experiment link",
          "doc": "Purpose: Record a URL for experiment details.\nValue: Single-line URL text.\nIf omitted: Empty URL.\nConditions: This is metadata, not an input download or authentication mechanism. Check downstream viewer link behavior separately.\nExample: https://example.org/experiment/sample_01.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--url"
          },
          "inputBinding": {
            "prefix": "--url",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "autosomal_reference_file",
          "type": [
            "null",
            "string"
          ],
          "label": "Custom autosomal names",
          "doc": "Purpose: Replace the entire autosomal set for the selected organism.\nValue: Readable text, one exact reference name per line (native extraction is whitespace-delimited); gzip accepted.\nIf omitted: Use the named built-in preset; unknown organism fails.\nConditions: Names must exactly match BAM/BED; no implicit chr aliases are added to a custom list. Empty/mismatched lists can produce misleading zeros. The program does not obtain reference sequences.\nExample: references/autosomes.txt.",
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--autosomal-reference-file"
          },
          "inputBinding": {
            "prefix": "--autosomal-reference-file",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "mitochondrial_reference_name",
          "type": [
            "null",
            "string"
          ],
          "label": "Mitochondrial reference name",
          "doc": "Purpose: Identify the single mitochondrial reference.\nValue: Exact BAM reference name.\nIf omitted: chrM.\nConditions: Unlike autosome presets, there is no automatic chr/bare alias. Wrong names silently change mitochondrial-related counts; this is not a mitochondrial FASTA path.\nExample: MT.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--mitochondrial-reference-name"
          },
          "inputBinding": {
            "prefix": "--mitochondrial-reference-name",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "excluded_region_files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "label": "Excluded-region BED files",
          "doc": "Purpose: Remove peaks and TSS that overlap any excluded region.\nValue: Ordered list of readable BED files, gzip accepted; native --excluded-region-file is repeated once per file.\nIf omitted: No excluded regions.\nConditions: This removes overlapping feature records; it does not filter all BAM reads before general QC. The fixed Core encoder cannot repeat a flag per array item. This input deliberately has no binding: consumers must show usages supplying it as read-only, never silently drop it. Manual native shape: --excluded-region-file a.bed --excluded-region-file b.bed.\nExample: [references/exclude-a.bed, references/exclude-b.bed].",
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--excluded-region-file"
          }
        },
        {
          "id": "threads",
          "type": [
            "null",
            "int"
          ],
          "label": "TSS concurrency",
          "doc": "Purpose: Limit simultaneously active TSS reference jobs.\nValue: Positive integer worker limit for the described usages.\nIf omitted: 1.\nConditions: Only TSS calculation uses these workers; it does not parallelize all BAM parsing. Native stoi lacks a positive check; zero/negative values defeat its equality-based concurrency cap.\nExample: 2.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          },
          "inputBinding": {
            "prefix": "--threads"
          }
        },
        {
          "id": "tss_extension",
          "type": [
            "null",
            "int"
          ],
          "label": "TSS flanking window",
          "doc": "Purpose: Set bases on each side of transcription starts.\nValue: Integer bases; use at least 50 and modest sizes for the described TSS usage.\nIf omitted: 1000.\nConditions: Only active with tss_file. The implementation reads 100 entries from each flank; a window of fewer than 100 bins can dereference past the map. 50 is a mechanical minimum, not a biologically endorsed choice; native parser does not check it. Very large values overflow signed arithmetic or exhaust memory.\nExample: 1000.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--tss-extension"
          },
          "inputBinding": {
            "prefix": "--tss-extension"
          }
        },
        {
          "id": "verbose",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Detailed progress",
          "doc": "Purpose: Print extra configuration/progress details.\nValue: A no-value switch.\nIf omitted: Normal summary and messages.\nConditions: May expose paths/read details; not a machine-readable result format.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          },
          "inputBinding": {
            "prefix": "--verbose"
          }
        },
        {
          "id": "ignore_read_groups",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Ignore BAM read groups",
          "doc": "Purpose: Combine read groups for bulk QC or group only by barcode.\nValue: A no-value switch.\nIf omitted: Use RG IDs when present.\nConditions: Without barcode mode this produces one name/fallback group; with barcode mode it still produces one group per barcode.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-read-groups"
          },
          "inputBinding": {
            "prefix": "--ignore-read-groups"
          }
        },
        {
          "id": "log_problematic_reads",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Log problematic reads",
          "doc": "Purpose: Write diagnostic read records per metrics group.\nValue: A no-value switch.\nIf omitted: No .problems files.\nConditions: Writes <metric-name>.problems in cwd, with overwrite and potentially large/sensitive read-level content. Names are unsanitized and must be unique and path-safe.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-problematic-reads"
          },
          "inputBinding": {
            "prefix": "--log-problematic-reads"
          }
        },
        {
          "id": "less_redundant",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Reduce readable summary",
          "doc": "Purpose: Suppress some redundant fields in the human-readable summary.\nValue: A no-value switch.\nIf omitted: Full readable summary.\nConditions: Despite native/package wording about JSON reduction, Metrics::to_json in 1.3.1 always emits the same field set. Pass the matching mkarv switch to reduce displayed viewer metrics; do not treat this as JSON data minimization.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--less-redundant"
          },
          "inputBinding": {
            "prefix": "--less-redundant"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured stdout",
          "doc": "Only stdout is collected; named metrics/viewer files and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Named files/directories or no data; no stdin pipeline is modeled."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Readable summary, progress, help or service startup text; not raw metrics JSON."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Warnings/errors or helper logging. Retain exit status and inspect actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public CLI parameters are inventoried. File contents, environment, filesystem aliases and port mappings remain outside the model."
        ],
        "missingOutputs": [
          "Only stdout has CWL collection. Named JSON, viewer trees, logs and service effects are result cards."
        ],
        "basis": "Exact App 19b31a6ab3a91fd944b2eefc0ff8a387bef2411d and upstream 15686234e707c3d779a8e45f39a390c29a8691f5."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "Fixed published command/parameter inventory and cited source; no container/browser or biological acceptance."
          ],
          "evidence": "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
          "date": "2026-11-19"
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
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-organism",
            "severity": "error",
            "doc": "Normal execution needs this nonempty positional value; queries can omit it.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "organism"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "organism"
                  },
                  "value": ""
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "required-alignment",
            "severity": "error",
            "doc": "Normal execution needs this nonempty positional value; queries can omit it.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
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
                  "op": "ne",
                  "ref": {
                    "input": "alignment"
                  },
                  "value": ""
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "known-organism-or-custom-autosomes",
            "severity": "error",
            "doc": "The collector needs a built-in preset or a nonempty custom reference-file argument; file contents still need checking.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "human"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "mouse"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "rat"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "fly"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "worm"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "organism"
                  },
                  "value": "yeast"
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "autosomal_reference_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "autosomal_reference_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "bounded-thread-usage",
            "severity": "error",
            "doc": "Use a positive concurrency cap; zero/negative values are accepted by stoi but do not enforce the intended cap.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
                      }
                    }
                  ]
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
            "key": "tss-window-mechanical-minimum",
            "severity": "error",
            "doc": "Operational bound from the 100-entry flank loops and signed 1+2*extension initialization. The native parser does not validate it; it is not an assay threshold.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "tss_extension"
                  },
                  "value": 50
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "tss_extension"
                  },
                  "value": 1073741822
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "tss_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "tss_file"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tss_extension"
                  }
                }
              ]
            }
          },
          {
            "key": "distinct-metrics-alignment",
            "severity": "error",
            "doc": "Protect a named input from metrics-file truncation. This lexical check cannot detect filesystem aliases or computed defaults.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "metrics_file"
                },
                {
                  "input": "alignment"
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "metrics_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "metrics_file"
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
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "alignment"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "distinct-metrics-peak_file",
            "severity": "error",
            "doc": "Protect a named input from metrics-file truncation. This lexical check cannot detect filesystem aliases or computed defaults.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "metrics_file"
                },
                {
                  "input": "peak_file"
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "metrics_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "metrics_file"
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
                        "input": "peak_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "peak_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "distinct-metrics-tss_file",
            "severity": "error",
            "doc": "Protect a named input from metrics-file truncation. This lexical check cannot detect filesystem aliases or computed defaults.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "metrics_file"
                },
                {
                  "input": "tss_file"
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "metrics_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "metrics_file"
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
                        "input": "tss_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "tss_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "distinct-metrics-autosomal_reference_file",
            "severity": "error",
            "doc": "Protect a named input from metrics-file truncation. This lexical check cannot detect filesystem aliases or computed defaults.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "metrics_file"
                },
                {
                  "input": "autosomal_reference_file"
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "metrics_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "metrics_file"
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
                        "input": "autosomal_reference_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "autosomal_reference_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native help",
            "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read this executable version without data. This is not the App packaging revision.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read this executable version without data. This is not the App packaging revision. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "read-groups",
            "label": "QC by BAM read group",
            "doc": "Use an already prepared BAM. RG IDs normally determine separate records; reads with missing/unknown RG can create additional fallback records. No peaks/TSS are measured unless explicitly requested.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              }
            ],
            "rules": [
              {
                "key": "select-read-groups",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "ignore_read_groups"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an already prepared BAM. RG IDs normally determine separate records; reads with missing/unknown RG can create additional fallback records. No peaks/TSS are measured unless explicitly requested. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  }
                ]
              },
              {
                "key": "native-output-default",
                "doc": "Omit metrics_file to retain the native cwd output sample.markdup.bam.ataqv.json. Use a fresh cwd and preserve that original JSON.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "combined",
            "label": "QC a combined bulk sample",
            "doc": "Ignore read groups, name the combined record, and preserve original JSON. Metadata and verbose output do not alter read selection.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "name"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "verbose"
              },
              {
                "input": "less_redundant"
              }
            ],
            "rules": [
              {
                "key": "select-combined",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ignore_read_groups"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "nucleus_barcode_tag"
                        }
                      }
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Ignore read groups, name the combined record, and preserve original JSON. Metadata and verbose output do not alter read selection. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  },
                  {
                    "ref": {
                      "input": "ignore_read_groups"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "name"
                    },
                    "value": "sample_01"
                  },
                  {
                    "ref": {
                      "input": "description"
                    },
                    "value": "ATAC sample one"
                  },
                  {
                    "ref": {
                      "input": "library_description"
                    },
                    "value": "Bulk ATAC library"
                  },
                  {
                    "ref": {
                      "input": "url"
                    },
                    "value": "https://example.org/experiment/sample_01"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "less_redundant"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "peak-tss",
            "label": "QC with peaks, TSS and exclusions",
            "doc": "Prepare a coordinate-sorted indexed BAM and assembly-matching BED resources first. This complete usage is read-only in current consumers because excluded_region_files requires repeated native flags. Do not generate a command that drops exclusions.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              }
            ],
            "rules": [
              {
                "key": "select-peak-tss",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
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
                            "input": "peak_file"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "peak_file"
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
                            "input": "tss_file"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "tss_file"
                          },
                          "value": ""
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "excluded_region_files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "excluded_region_files"
                      },
                      "min": 1
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a coordinate-sorted indexed BAM and assembly-matching BED resources first. This complete usage is read-only in current consumers because excluded_region_files requires repeated native flags. Do not generate a command that drops exclusions. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  },
                  {
                    "ref": {
                      "input": "peak_file"
                    },
                    "value": "peaks/sample.bed.gz"
                  },
                  {
                    "ref": {
                      "input": "tss_file"
                    },
                    "value": "references/tss.bed.gz"
                  },
                  {
                    "ref": {
                      "input": "excluded_region_files"
                    },
                    "value": [
                      "references/exclude-a.bed",
                      "references/exclude-b.bed"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "tss_extension"
                    },
                    "value": 1000
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "nuclei",
            "label": "Group QC by nucleus barcode",
            "doc": "Use string CB tags and safe unique barcodes. Ignoring RG combines the same barcode across read groups; missing tags enter no_barcode. This does not discover valid cells.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "ignore_read_groups"
              }
            ],
            "rules": [
              {
                "key": "select-nuclei",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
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
                            "input": "nucleus_barcode_tag"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "nucleus_barcode_tag"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use string CB tags and safe unique barcodes. Ignoring RG combines the same barcode across read groups; missing tags enter no_barcode. This does not discover valid cells. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  },
                  {
                    "ref": {
                      "input": "nucleus_barcode_tag"
                    },
                    "value": "CB"
                  },
                  {
                    "ref": {
                      "input": "ignore_read_groups"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "custom-reference",
            "label": "QC a custom reference set",
            "doc": "Supply the complete intended autosomal list and exact mitochondrial name; confirm they match the BAM. Problem logs and original JSON remain separate outputs.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "name"
              },
              {
                "input": "log_problematic_reads"
              }
            ],
            "rules": [
              {
                "key": "select-custom-reference",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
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
                            "input": "autosomal_reference_file"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "autosomal_reference_file"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the complete intended autosomal list and exact mitochondrial name; confirm they match the BAM. Problem logs and original JSON remain separate outputs. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "custom_assembly"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  },
                  {
                    "ref": {
                      "input": "autosomal_reference_file"
                    },
                    "value": "references/autosomes.txt"
                  },
                  {
                    "ref": {
                      "input": "mitochondrial_reference_name"
                    },
                    "value": "MT"
                  },
                  {
                    "ref": {
                      "input": "ignore_read_groups"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "name"
                    },
                    "value": "sample_01"
                  },
                  {
                    "ref": {
                      "input": "log_problematic_reads"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "auto-peaks",
            "label": "Use metric-name peak files",
            "doc": "Prepare one <metric-name>.peaks file in cwd for every group; in this example sample_01.peaks. auto is a filename convention, not a peak caller or automatic download.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "peak_file"
              },
              {
                "input": "tss_file"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "name"
              },
              {
                "input": "nucleus_barcode_tag"
              },
              {
                "input": "description"
              },
              {
                "input": "library_description"
              },
              {
                "input": "url"
              },
              {
                "input": "autosomal_reference_file"
              },
              {
                "input": "mitochondrial_reference_name"
              },
              {
                "input": "excluded_region_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "tss_extension"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "log_problematic_reads"
              },
              {
                "input": "less_redundant"
              }
            ],
            "common": [
              {
                "input": "organism"
              },
              {
                "input": "alignment"
              },
              {
                "input": "metrics_file"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "name"
              },
              {
                "input": "peak_file"
              }
            ],
            "rules": [
              {
                "key": "select-auto-peaks",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "peak_file"
                      },
                      "value": "auto"
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare one <metric-name>.peaks file in cwd for every group; in this example sample_01.peaks. auto is a filename convention, not a peak caller or automatic download. All paths are illustrative backend-visible resources; prepare them first.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "organism"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": "alignments/sample.markdup.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics_file"
                    },
                    "value": "results/sample.ataqv.json.gz"
                  },
                  {
                    "ref": {
                      "input": "ignore_read_groups"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "name"
                    },
                    "value": "sample_01"
                  },
                  {
                    "ref": {
                      "input": "peak_file"
                    },
                    "value": "auto"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "default-metrics",
              "optional-metrics",
              "problems"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Readable output",
            "doc": "Read stdout with stderr and exit status. CWL captures it in report.txt; it is not the original metrics JSON. A successful helper or existing file does not establish assay quality.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics",
            "doc": "Inspect diagnostics and actual artifact contents; failure can leave partial output. Historical package tests are not rerun by reading this description.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "metrics",
            "label": "Original JSON metrics",
            "doc": "Read the original file selected by metrics_file, or <BAM-basename>.ataqv.json in cwd. Each outer-array record has ataqv_version, timestamp and metrics. Preserve this original: mkarv data/*.json.gz is transformed into a different schema. total_reads counts alignment records; hqaa counts primary nonduplicate proper paired autosomal alignments with MAPQ>=30 through the QC classifier, not unique molecules. total_autosomal_reads and total_mitochondrial_reads are reached only after the classifier and proper-pair conditions, not all alignments on those references. Compare denominators explicitly.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "pathFrom": {
              "input": "metrics_file"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "metrics_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "metrics_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "default-metrics",
            "label": "Default original JSON",
            "doc": "Omitted/empty metrics_file produces ./<BAM-basename>.ataqv.json, retaining the .bam suffix. It can overwrite an earlier output and be empty/partial on failure. Check original record names, counts and warnings.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                          "input": "metrics_file"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "metrics_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "optional-metrics",
            "label": "Peak, fragment and TSS interpretation",
            "doc": "Original metrics.hqaa_in_peaks increments once for EACH overlapping peak per qualifying alignment; hqaa_overlapping_peaks_percent likewise sums per-peak overlaps divided by hqaa. Both can double-count overlapping peaks; the percentage can exceed 100 and is not a distinct-read FRiP without additional peak assumptions. Original fragment_length_counts is always limited to 0..1000, and its fractions use total_reads, not the retained-fragment sum. TSS uses indexed fragment coverage and mean outer-100-bin normalization; zero retained TSS/zero flanks can yield nonfinite/null values. Its HQ predicate does not independently exclude QCFAIL as the main classifier does. Inspect original JSON, BAM flags/header/index, peak/TSS/exclusion inputs and stderr; no universal quality cutoff is asserted.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "problems",
            "label": "Problematic-read files",
            "doc": "Creates <metric-name>.problems in cwd per observed group. Overwrites existing names and records sensitive read-level diagnostics; an empty log is not a scientific quality certificate.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/ataqv.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Metrics.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/Peaks.cpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/HTS.hpp",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/cpp/IO.cpp",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "log_problematic_reads"
                  },
                  "value": true
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "partial",
          "basis": "All 21 CLI inputs are described; excluded_region_files has no binding because the fixed profile cannot repeat flags. Usages with that input are read-only. File semantics and scientific interpretation remain runtime conditions."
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
      "id": "#make-viewer",
      "class": "CommandLineTool",
      "label": "Generate a static metrics viewer",
      "doc": "Combine compatible original ataqv metrics files into a local viewer. Do not feed transformed viewer data back as original input. Duplicate metrics.name values silently retain only the last record. Names become filenames without sanitization: require unique filename-safe names without slashes/traversal. Source logic is locally probed; full static-resource closure, browser interaction and exports are not revalidated here. Use the explicit executable after taf-ataqv. Wrapper --help/--version describe the App; native queries belong to each entry. String paths are backend-visible with no CWL staging. Prepare readable local resources and distinct writable outputs. Relative names resolve in the working directory. Prefix leading-dash paths with ./ or use absolute paths. The fixed word encoder preserves ordinary spaces/apostrophes but rejects NUL/CR/LF and unsupported shell transport characters. Standard CWL captures stdout in report.txt before execution: do not use that same resolved path or an alias as an input/output or place it inside a directory being replaced. Result cards do not collect named artifacts. Native images are linux/amd64 and linux/arm64. Fixed source, isolated Python probes, argv-only backend tests, packaged runtime and scientific acceptance are separate evidence; this revision does not claim real BAM/container/browser acceptance.",
      "baseCommand": [
        "taf-ataqv",
        "mkarv"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native usage",
          "doc": "Purpose: Print usage for this executable.\nValue: A no-value --help switch.\nIf omitted: Do not request usage; normal requirements apply.\nConditions: ataqv exits 1 after valid usage; Python helpers and ataqv-viewer exit 0. This is separate from wrapper help.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "inputBinding": {
            "position": -100,
            "prefix": "--help"
          }
        },
        {
          "id": "version",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native version",
          "doc": "Purpose: Print the upstream version.\nValue: A no-value --version switch.\nIf omitted: Do not request version.\nConditions: ataqv 1.3.1 prints 1.3.1 and exits 1; mkarv prints it and exits 0.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          },
          "inputBinding": {
            "position": -99,
            "prefix": "--version"
          }
        },
        {
          "id": "directory",
          "type": [
            "null",
            "string"
          ],
          "label": "New viewer directory",
          "doc": "Purpose: Copy the web template and write transformed data/configuration.\nValue: New output directory, separate from inputs/template and their parents.\nIf omitted: Required positional value.\nConditions: Existing directory refuses unless force; force recursively deletes it BEFORE validating metrics or template. Never choose cwd, a parent of inputs/template or a shared directory. Partial output remains on later failure.\nExample: results/viewer.",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "metrics",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "label": "Original metrics files",
          "doc": "Purpose: Load one or more original outer-array ataqv JSON files.\nValue: Backend-visible JSON or gzip files, in desired precedence order.\nIf omitted: Native argparse permits zero files and can write an empty viewer with exit 0; the described data usage requires at least one.\nConditions: Every metrics.name must be unique and filename-safe across all input records. Same names overwrite silently in the in-memory dictionary. Generated data/*.json.gz has another schema and is not an equivalent input.\nExample: [results/sample_01.ataqv.json.gz, results/sample_02.ataqv.json.gz].",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_words_v1(self))"
          }
        },
        {
          "id": "description",
          "type": [
            "null",
            "string"
          ],
          "label": "Viewer description",
          "doc": "Purpose: Label the assembled comparison.\nValue: Single-line free text.\nIf omitted: Empty description.\nConditions: Metadata only; does not alter QC or sample matching.\nExample: ATAC comparison.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--description",
            "short": "-d"
          },
          "inputBinding": {
            "prefix": "--description",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "reference",
          "type": [
            "null",
            "string"
          ],
          "label": "Fragment distribution reference",
          "doc": "Purpose: Set the comparison distribution used for fragment-length distance.\nValue: SRR891268, calculate, or JSON(.gz) object mapping integer-length strings to counts.\nIf omitted: Bundled SRR891268 distribution; no download.\nConditions: calculate pools ALL supplied metrics including the tested sample, despite help saying the rest. Distance is the signed largest CDF difference, not an absolute KS p-value; sparse unequal keys are zipped by order without coordinate alignment. Supply every length 0..maximum with zero counts where needed. Native advertised CSV/TSV fallback fails under Python 3 due to bytes/text parsing; use JSON.\nExample: references/fragment-counts.json.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference",
            "short": "-r"
          },
          "inputBinding": {
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "peak_reference",
          "type": [
            "null",
            "string"
          ],
          "label": "Peak curve reference",
          "doc": "Purpose: Set comparison cumulative HQAA and territory curves.\nValue: SRR891268 or JSON(.gz) with arrays cumulative_fraction_of_hqaa and cumulative_fraction_of_territory (intended percentiles 1..100).\nIf omitted: Bundled SRR891268 curves.\nConditions: calculate is advertised but this fixed Python 3 implementation retains map objects and fails while serializing configuration.js, after partial output. CSV/TSV fallback also fails from bytes/text parsing. Use bundled curves or valid JSON and check array lengths/values.\nExample: references/peak-curves.json.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--peak-reference",
            "short": "-p"
          },
          "inputBinding": {
            "prefix": "--peak-reference",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "template_directory",
          "type": [
            "null",
            "string"
          ],
          "label": "Viewer template",
          "doc": "Purpose: Choose the static app tree copied into the new output.\nValue: Readable template tree containing index.html and js/, or literal auto.\nIf omitted: auto searches installed ../share/ataqv/web then source ../web relative to the script.\nConditions: Must not already contain data/ because the script creates it without exist_ok. Do not point to an old generated viewer. force must never delete the template or an ancestor. Custom templates need their own resource/browser checks.\nExample: /opt/ataqv/share/ataqv/web.",
          "taffish:inputRole": "input-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--template-directory",
            "short": "-t"
          },
          "inputBinding": {
            "prefix": "--template-directory",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "concurrency",
          "type": [
            "null",
            "int"
          ],
          "label": "Transformation processes",
          "doc": "Purpose: Choose concurrent metrics loading/writing processes.\nValue: Positive integer process count for this usage.\nIf omitted: 1; any native value <=1 runs serially.\nConditions: More workers increase resource use and do not resolve duplicate-name or output-path conflicts.\nExample: 2.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--concurrency",
            "short": "-c"
          },
          "inputBinding": {
            "prefix": "--concurrency"
          }
        },
        {
          "id": "maximum_fragment_length",
          "type": [
            "null",
            "int"
          ],
          "label": "Maximum compared fragment length",
          "doc": "Purpose: Truncate and renormalize the fragment histogram for comparison.\nValue: Nonnegative integer base-pair length.\nIf omitted: 1000.\nConditions: Original ataqv 1.3.1 JSON only records 0..1000; a larger value cannot recover missing longer fragments. Values beyond reference support can warn; sparse grids can distort the signed CDF comparison.\nExample: 500.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--maximum-fragment-length",
            "short": "-m"
          },
          "inputBinding": {
            "prefix": "--maximum-fragment-length"
          }
        },
        {
          "id": "force",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Replace an owned viewer tree",
          "doc": "Purpose: Permit recursive deletion of the existing destination before regeneration.\nValue: A no-value switch.\nIf omitted: Refuse an existing directory.\nConditions: Destructive to that entire directory before input validation; use a dedicated disposable output and preserve originals elsewhere.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          },
          "inputBinding": {
            "prefix": "--force"
          }
        },
        {
          "id": "indent",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Pretty-print JSON",
          "doc": "Purpose: Indent generated data and configuration.\nValue: A no-value switch.\nIf omitted: Compact JSON.\nConditions: Only serialization formatting changes; this does not preserve the original input schema.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--indent",
            "short": "-i"
          },
          "inputBinding": {
            "prefix": "--indent"
          }
        },
        {
          "id": "less_redundant",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Display fewer metrics",
          "doc": "Purpose: Set the reduced viewer-display mode.\nValue: A no-value switch.\nIf omitted: Full viewer display.\nConditions: Match the intended readable ataqv mode; this is not erasure of original or transformed data fields.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--less-redundant",
            "short": "-l"
          },
          "inputBinding": {
            "prefix": "--less-redundant"
          }
        },
        {
          "id": "verbose",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Verbose generator logging",
          "doc": "Purpose: Enable debug-level logger output.\nValue: A no-value switch.\nIf omitted: INFO messages on stderr.\nConditions: Does not validate the browser or assay.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          },
          "inputBinding": {
            "prefix": "--verbose"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured stdout",
          "doc": "Only stdout is collected; named metrics/viewer files and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Named files/directories or no data; no stdin pipeline is modeled."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Readable summary, progress, help or service startup text; not raw metrics JSON."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Warnings/errors or helper logging. Retain exit status and inspect actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public CLI parameters are inventoried. File contents, environment, filesystem aliases and port mappings remain outside the model."
        ],
        "missingOutputs": [
          "Only stdout has CWL collection. Named JSON, viewer trees, logs and service effects are result cards."
        ],
        "basis": "Exact App 19b31a6ab3a91fd944b2eefc0ff8a387bef2411d and upstream 15686234e707c3d779a8e45f39a390c29a8691f5."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "Fixed published command/parameter inventory and cited source; no container/browser or biological acceptance."
          ],
          "evidence": "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
          "date": "2026-11-19"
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
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-directory",
            "severity": "error",
            "doc": "Normal execution needs this nonempty positional value; queries can omit it.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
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
                  "op": "ne",
                  "ref": {
                    "input": "directory"
                  },
                  "value": ""
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "nonempty-metrics-usage",
            "severity": "error",
            "doc": "This data-viewer usage requires at least one original metrics file; native zero-file success only creates an empty viewer.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "metrics"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "metrics"
                  },
                  "min": 1
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "supported-peak-reference",
            "severity": "error",
            "doc": "The advertised calculate branch fails in the packaged Python 3 implementation; choose the bundled default or valid JSON for this usable description.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "ne",
              "ref": {
                "input": "peak_reference"
              },
              "value": "calculate"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "peak_reference"
                  }
                }
              ]
            }
          },
          {
            "key": "nonnegative-fragment-window",
            "severity": "error",
            "doc": "Use a nonnegative comparison range; native parser does not enforce it.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "maximum_fragment_length"
              },
              "value": 0
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "maximum_fragment_length"
                  }
                }
              ]
            }
          },
          {
            "key": "positive-worker-usage",
            "severity": "error",
            "doc": "The described worker count is positive; native <=1 falls back to serial.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "concurrency"
              },
              "value": 1
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "concurrency"
                  }
                }
              ]
            }
          },
          {
            "key": "distinct-template",
            "severity": "error",
            "doc": "Do not overwrite the template. This lexical check does not detect ancestors or aliases; verify full paths.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "directory"
                },
                {
                  "input": "template_directory"
                }
              ]
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "version"
                        },
                        "value": true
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
                        "input": "template_directory"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "template_directory"
                      },
                      "value": ""
                    }
                  ]
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "template_directory"
                  },
                  "value": "auto"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native help",
            "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read this executable version without data. This is not the App packaging revision.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "version"
              }
            ],
            "rules": [
              {
                "key": "select-version",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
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
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read this executable version without data. This is not the App packaging revision. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "single",
            "label": "View one original metrics file",
            "doc": "Use the bundled template and reference curves; inspect original JSON names and counts before generating.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              }
            ],
            "rules": [
              {
                "key": "select-single",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "metrics"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the bundled template and reference curves; inspect original JSON names and counts before generating. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz"
                    ]
                  }
                ]
              },
              {
                "key": "bundled-demo",
                "doc": "Use the bundled tiny smoke metrics to explore viewer generation. This fixture tests packaging behavior, not assay thresholds or real sample quality.",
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
                    "value": "results/demo-viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "/opt/ataqv/share/testdata/smoke-basic.ataqv.json.gz"
                    ]
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "multiple",
            "label": "Compare several original metrics files",
            "doc": "Ensure all record names are unique across files; later same-name records otherwise silently replace earlier ones.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "indent"
              },
              {
                "input": "verbose"
              }
            ],
            "rules": [
              {
                "key": "select-multiple",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "metrics"
                      },
                      "min": 2
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Ensure all record names are unique across files; later same-name records otherwise silently replace earlier ones. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz",
                      "results/sample_02.ataqv.json.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "description"
                    },
                    "value": "ATAC comparison"
                  },
                  {
                    "ref": {
                      "input": "concurrency"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "indent"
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
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "custom-reference",
            "label": "Use explicit JSON references",
            "doc": "Provide complete coordinate-aligned fragment counts and valid 1..100 percentile peak curves in JSON. CSV/TSV and peak calculate are broken in this version.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "maximum_fragment_length"
              }
            ],
            "rules": [
              {
                "key": "select-custom-reference",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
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
                          "op": "ne",
                          "ref": {
                            "input": "reference"
                          },
                          "value": "calculate"
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "reference"
                          },
                          "value": "SRR891268"
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "peak_reference"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "peak_reference"
                              },
                              "value": ""
                            }
                          ]
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "peak_reference"
                          },
                          "value": "SRR891268"
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide complete coordinate-aligned fragment counts and valid 1..100 percentile peak curves in JSON. CSV/TSV and peak calculate are broken in this version. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "references/fragment-counts.json"
                  },
                  {
                    "ref": {
                      "input": "peak_reference"
                    },
                    "value": "references/peak-curves.json"
                  },
                  {
                    "ref": {
                      "input": "maximum_fragment_length"
                    },
                    "value": 500
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "reduced",
            "label": "Generate a reduced display",
            "doc": "Select fewer displayed metrics; originals and transformed data still retain counts.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "less_redundant"
              }
            ],
            "rules": [
              {
                "key": "select-reduced",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "less_redundant"
                      },
                      "value": true
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select fewer displayed metrics; originals and transformed data still retain counts. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "less_redundant"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "pooled-reference",
            "label": "Compare against the whole supplied set",
            "doc": "calculate uses all supplied metrics including each metric being compared; this is not leave-one-out. A single sample compares with itself.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "reference"
              }
            ],
            "rules": [
              {
                "key": "select-pooled-reference",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "reference"
                      },
                      "value": "calculate"
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "calculate uses all supplied metrics including each metric being compared; this is not leave-one-out. A single sample compares with itself. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": "calculate"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "replace",
            "label": "Replace a dedicated viewer output",
            "doc": "Only select force after confirming this directory is exclusively an old disposable viewer, outside all inputs/template/parents. Deletion occurs before input checks.",
            "level": "basic",
            "kind": "generation",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "description"
              },
              {
                "input": "reference"
              },
              {
                "input": "peak_reference"
              },
              {
                "input": "template_directory"
              },
              {
                "input": "concurrency"
              },
              {
                "input": "maximum_fragment_length"
              },
              {
                "input": "force"
              },
              {
                "input": "indent"
              },
              {
                "input": "less_redundant"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "metrics"
              },
              {
                "input": "force"
              },
              {
                "input": "template_directory"
              }
            ],
            "rules": [
              {
                "key": "select-replace",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "help"
                            },
                            "value": true
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "eq",
                            "ref": {
                              "input": "version"
                            },
                            "value": true
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "force"
                      },
                      "value": true
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Only select force after confirming this directory is exclusively an old disposable viewer, outside all inputs/template/parents. Deletion occurs before input checks. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": [
                      "results/sample_01.ataqv.json.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "template_directory"
                    },
                    "value": "/opt/ataqv/share/ataqv/web"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "viewer",
              "transformed-data"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Readable output",
            "doc": "Read stdout with stderr and exit status. CWL captures it in report.txt; it is not the original metrics JSON. A successful helper or existing file does not establish assay quality.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics",
            "doc": "Inspect diagnostics and actual artifact contents; failure can leave partial output. Historical package tests are not rerun by reading this description.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "viewer",
            "label": "Generated viewer tree",
            "doc": "Writes index.html, js/configuration.js, copied assets and data/<metrics.name>.json.gz under directory. Whole-tree replacement needs force; later failure leaves partial artifacts. The bundled template includes local JS/CSS/fonts with packaging fixes, but browser policy/exports need runtime verification. Use the service entry if local-file loading is blocked.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "pathFrom": {
              "input": "directory"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          },
          {
            "key": "transformed-data",
            "label": "Transformed metrics and comparisons",
            "doc": "data/<name>.json.gz contains an array of flattened metrics, not the original {ataqv_version,timestamp,metrics} records. Fragment fractions are renormalized over retained lengths; signed fragment_length_distance is added. configuration.js then removes peaks/peaks_fields and adds percentages. Preserve original ataqv JSON for authoritative counts, timestamps and comparison. Browser display and export are separate checks.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/index.html",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/web/js/ataqv.js",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/Makefile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "version"
                    },
                    "value": true
                  }
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Complete for named common usages and supported bindings; file semantics and runtime conditions remain manual."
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
      "id": "#raw-server",
      "class": "CommandLineTool",
      "label": "Serve a viewer with the raw upstream helper",
      "doc": "Compatibility HTTP helper using Python TCPServer on all interfaces. It has no bind-address/host-port/authentication/TLS/readiness controls, can serve arbitrary directories, and logs requests to stderr. Prefer #viewer-server for explicit host URL and loopback control. It does not generate a viewer. Use the explicit executable after taf-ataqv. Wrapper --help/--version describe the App; native queries belong to each entry. String paths are backend-visible with no CWL staging. Prepare readable local resources and distinct writable outputs. Relative names resolve in the working directory. Prefix leading-dash paths with ./ or use absolute paths. The fixed word encoder preserves ordinary spaces/apostrophes but rejects NUL/CR/LF and unsupported shell transport characters. Standard CWL captures stdout in report.txt before execution: do not use that same resolved path or an alias as an input/output or place it inside a directory being replaced. Result cards do not collect named artifacts. Native images are linux/amd64 and linux/arm64. Fixed source, isolated Python probes, argv-only backend tests, packaged runtime and scientific acceptance are separate evidence; this revision does not claim real BAM/container/browser acceptance.",
      "baseCommand": [
        "taf-ataqv",
        "srvarv"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native usage",
          "doc": "Purpose: Print usage for this executable.\nValue: A no-value --help switch.\nIf omitted: Do not request usage; normal requirements apply.\nConditions: ataqv exits 1 after valid usage; Python helpers and ataqv-viewer exit 0. This is separate from wrapper help.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "inputBinding": {
            "position": -100,
            "prefix": "--help"
          }
        },
        {
          "id": "port",
          "type": [
            "null",
            "int"
          ],
          "label": "Raw listen port",
          "doc": "Purpose: Select the server TCP port.\nValue: Integer port; use a free 1..65535 value for the described fixed-URL usage.\nIf omitted: 8000.\nConditions: Native 0 requests an ephemeral port but the printed URL still says 0. Binds all interfaces; Docker/Podman need separate host loopback mapping. Not recommended for shared-network Apptainer because no loopback bind option exists.\nExample: 8765.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "inputBinding": {
            "prefix": "--port"
          }
        },
        {
          "id": "instance",
          "type": [
            "null",
            "string"
          ],
          "label": "Existing viewer directory",
          "doc": "Purpose: Serve files from an existing directory.\nValue: Directory previously generated by mkarv, including index.html and local assets.\nIf omitted: Current working directory, which may expose unrelated files.\nConditions: There is no viewer/index validation and socket binding occurs before chdir. Never infer a valid viewer from an HTTP listing. Symlinks can expose data outside the directory.\nExample: results/viewer.",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self))"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured stdout",
          "doc": "Only stdout is collected; named metrics/viewer files and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Named files/directories or no data; no stdin pipeline is modeled."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Readable summary, progress, help or service startup text; not raw metrics JSON."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Warnings/errors or helper logging. Retain exit status and inspect actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public CLI parameters are inventoried. File contents, environment, filesystem aliases and port mappings remain outside the model."
        ],
        "missingOutputs": [
          "Only stdout has CWL collection. Named JSON, viewer trees, logs and service effects are result cards."
        ],
        "basis": "Exact App 19b31a6ab3a91fd944b2eefc0ff8a387bef2411d and upstream 15686234e707c3d779a8e45f39a390c29a8691f5."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "Fixed published command/parameter inventory and cited source; no container/browser or biological acceptance."
          ],
          "evidence": "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
          "date": "2026-11-19"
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
                "input": "instance"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "raw-known-port-usage",
            "severity": "error",
            "doc": "Use a specific nonzero port for this documented URL workflow; native zero has different semantics.",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "port"
                  },
                  "value": 1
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
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native help",
            "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "port"
              },
              {
                "input": "instance"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "serve",
            "label": "Serve an existing viewer for compatibility",
            "doc": "First generate an owned viewer with mkarv. For Docker/Podman map host 127.0.0.1:8765 to container 8000 outside this interface, then browse host port 8765. This helper binds all interfaces and has no authentication/TLS; prefer the packaged helper for new use.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "port"
              },
              {
                "input": "instance"
              }
            ],
            "common": [
              {
                "input": "port"
              },
              {
                "input": "instance"
              }
            ],
            "rules": [
              {
                "key": "select-serve",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "instance"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "instance"
                          },
                          "value": ""
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "First generate an owned viewer with mkarv. For Docker/Podman map host 127.0.0.1:8765 to container 8000 outside this interface, then browse host port 8765. This helper binds all interfaces and has no authentication/TLS; prefer the packaged helper for new use. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": 8000
                  },
                  {
                    "ref": {
                      "input": "instance"
                    },
                    "value": "results/viewer"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "http"
            ],
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Readable output",
            "doc": "Read stdout with stderr and exit status. CWL captures it in report.txt; it is not the original metrics JSON. A successful helper or existing file does not establish assay quality.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics",
            "doc": "Inspect diagnostics and actual artifact contents; failure can leave partial output. Historical package tests are not rerun by reading this description.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "http",
            "label": "Raw foreground HTTP session",
            "doc": "Prints container-side URL; no host-port translation or readiness gate. Ctrl-C catches KeyboardInterrupt, calls shutdown and prints Shutting down; do not assume the packaged-helper 130/143 contract. Real wrapper signal behavior was not tested here. No new metrics are generated.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/srvarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "help"
                },
                "value": true
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Complete for named common usages and supported bindings; file semantics and runtime conditions remain manual."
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
      "id": "#viewer-server",
      "class": "CommandLineTool",
      "label": "Serve an existing viewer with host URL and readiness",
      "doc": "Foreground Python HTTP helper over a previously generated mkarv tree. This fixed helper prints starting/host URL/SSH/Ctrl-C/log before starting its child, then checks its own banner and matching index.html body before ready. It does not generate data or add authentication/TLS. It lacks a stopping marker, uses a fixed default log and has an unbounded cleanup wait; current GUI release gates are not asserted for this historical binary. Use the explicit executable after taf-ataqv. Wrapper --help/--version describe the App; native queries belong to each entry. String paths are backend-visible with no CWL staging. Prepare readable local resources and distinct writable outputs. Relative names resolve in the working directory. Prefix leading-dash paths with ./ or use absolute paths. The fixed word encoder preserves ordinary spaces/apostrophes but rejects NUL/CR/LF and unsupported shell transport characters. Standard CWL captures stdout in report.txt before execution: do not use that same resolved path or an alias as an input/output or place it inside a directory being replaced. Result cards do not collect named artifacts. Native images are linux/amd64 and linux/arm64. Fixed source, isolated Python probes, argv-only backend tests, packaged runtime and scientific acceptance are separate evidence; this revision does not claim real BAM/container/browser acceptance.",
      "baseCommand": [
        "taf-ataqv",
        "ataqv-viewer"
      ],
      "inputs": [
        {
          "id": "help",
          "type": [
            "null",
            "boolean"
          ],
          "label": "Show native usage",
          "doc": "Purpose: Print usage for this executable.\nValue: A no-value --help switch.\nIf omitted: Do not request usage; normal requirements apply.\nConditions: ataqv exits 1 after valid usage; Python helpers and ataqv-viewer exit 0. This is separate from wrapper help.\nExample: true.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "inputBinding": {
            "position": -100,
            "prefix": "--help"
          }
        },
        {
          "id": "directory",
          "type": [
            "null",
            "string"
          ],
          "label": "Generated viewer directory",
          "doc": "Purpose: Serve an existing mkarv result tree.\nValue: Existing directory with a nonempty index.html and complete local runtime assets.\nIf omitted: Required positional value.\nConditions: A missing directory or missing/empty index.html fails with a mkarv generation hint. This precheck does not validate data/assets or prevent symlink exposure; serve only an owned reviewed tree.\nExample: results/viewer.",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "port",
          "type": [
            "null",
            "int"
          ],
          "label": "Container listen port",
          "doc": "Purpose: Choose the TCP port opened by Python.\nValue: Positive integer.\nIf omitted: 8000.\nConditions: Integer 1..65535. Docker/Podman mapping must target this container port; Apptainer shares the host namespace.\nExample: 8000.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "inputBinding": {
            "prefix": "--port"
          }
        },
        {
          "id": "host_port",
          "type": [
            "null",
            "int"
          ],
          "label": "Displayed host port",
          "doc": "Purpose: Set the port printed in URL and SSH guidance.\nValue: Positive integer.\nIf omitted: Same as port.\nConditions: Integer 1..65535. Display only: it does not publish any port or verify host connectivity.\nExample: 8765.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          },
          "inputBinding": {
            "prefix": "--host-port"
          }
        },
        {
          "id": "startup_timeout",
          "type": [
            "null",
            "int"
          ],
          "label": "Readiness wait",
          "doc": "Purpose: Bound the readiness loop count.\nValue: Positive integer.\nIf omitted: 30 iterations with one-second sleeps plus probe time.\nConditions: Positive integer. It is approximate seconds, not a strict wall-clock deadline; each HTTP probe has its own one-second timeout. It does not bound cleanup wait.\nExample: 30.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          },
          "inputBinding": {
            "prefix": "--startup-timeout"
          }
        },
        {
          "id": "url_host",
          "type": [
            "null",
            "string"
          ],
          "label": "Displayed URL host",
          "doc": "Purpose: Set the host string shown to users.\nValue: Single-line text/path.\nIf omitted: 127.0.0.1.\nConditions: Display only; does not change bind address, port mapping or DNS. SSH example always targets loopback. Use a trusted reachable host label without pretending authentication/TLS exists.\nExample: 127.0.0.1.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
          },
          "inputBinding": {
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "bind_address",
          "type": [
            "null",
            "string"
          ],
          "label": "Service bind address",
          "doc": "Purpose: Choose the Python server listen interface.\nValue: Single-line text/path.\nIf omitted: 0.0.0.0 inside the container.\nConditions: For Docker/Podman publish host loopback only. For Apptainer explicitly use 127.0.0.1. IPv6 readiness construction is not bracket-aware; this description demonstrates IPv4 only.\nExample: 127.0.0.1.",
          "taffish:inputRole": "value",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          },
          "inputBinding": {
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          }
        },
        {
          "id": "log_file",
          "type": [
            "null",
            "string"
          ],
          "label": "HTTP request log",
          "doc": "Purpose: Redirect server banner and requests away from terminal output.\nValue: Single-line text/path.\nIf omitted: /tmp/ataqv-viewer.log, truncated on each start.\nConditions: Choose a unique owned writable file with existing parent, outside the served tree. The default is shared, not a private session root; concurrent invocations can conflict. It remains after exit and can contain access metadata.\nExample: /tmp/owned-ataqv-session/http.log.",
          "taffish:inputRole": "output-path",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-file"
          },
          "inputBinding": {
            "prefix": "--log-file",
            "valueFrom": "$(tf_word_v1(self))"
          }
        }
      ],
      "stdout": "report.txt",
      "outputs": [
        {
          "id": "captured_stdout",
          "type": "File",
          "label": "Captured stdout",
          "doc": "Only stdout is collected; named metrics/viewer files and stderr are separate.",
          "outputBinding": {
            "glob": "report.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Named files/directories or no data; no stdin pipeline is modeled."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Readable summary, progress, help or service startup text; not raw metrics JSON."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Warnings/errors or helper logging. Retain exit status and inspect actual artifacts."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "All public CLI parameters are inventoried. File contents, environment, filesystem aliases and port mappings remain outside the model."
        ],
        "missingOutputs": [
          "Only stdout has CWL collection. Named JSON, viewer trees, logs and service effects are result cards."
        ],
        "basis": "Exact App 19b31a6ab3a91fd944b2eefc0ff8a387bef2411d and upstream 15686234e707c3d779a8e45f39a390c29a8691f5."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "scope": [
            "Fixed published command/parameter inventory and cited source; no container/browser or biological acceptance."
          ],
          "evidence": "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
          "date": "2026-11-19"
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
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "url_host"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "log_file"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-directory",
            "severity": "error",
            "doc": "Normal execution needs this nonempty positional value; queries can omit it.",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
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
                  "op": "ne",
                  "ref": {
                    "input": "directory"
                  },
                  "value": ""
                }
              ]
            },
            "when": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "help"
                },
                "value": true
              }
            }
          },
          {
            "key": "port-range",
            "severity": "error",
            "doc": "The helper rejects port values outside 1..65535.",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "port"
                  },
                  "value": 1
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
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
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
            "doc": "The helper rejects port values outside 1..65535.",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "host_port"
                  },
                  "value": 1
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
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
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
            "key": "positive-timeout",
            "severity": "error",
            "doc": "The helper rejects a nonpositive readiness-loop limit.",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "assert": {
              "op": "ge",
              "ref": {
                "input": "startup_timeout"
              },
              "value": 1
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native help",
            "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0.",
            "level": "basic",
            "kind": "query",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "url_host"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "log_file"
              }
            ],
            "common": [
              {
                "input": "help"
              }
            ],
            "rules": [
              {
                "key": "select-help",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable native help without data. ataqv returns 1 intentionally; the other helpers return 0. All paths are illustrative backend-visible resources; prepare them first.",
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
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "docker-podman",
            "label": "View through a host loopback mapping",
            "doc": "First run mkarv results/viewer ORIGINAL.json. Prepare a unique owned log parent. Outside the interface set TAFFISH_CONTAINER_BACKEND=docker and TAFFISH_DOCKER_RUN_ARGS=\"-p 127.0.0.1:8765:8000\"; for Podman use its corresponding backend and RUN_ARGS variable. Visit http://127.0.0.1:8765/. On a remote machine use ssh -N -L 8765:127.0.0.1:8765 user@server. Keep the foreground session and stop with Ctrl-C; do not use a PID-only service-manager claim.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "url_host"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "log_file"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "url_host"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "log_file"
              }
            ],
            "rules": [
              {
                "key": "select-docker-podman",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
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
                              "input": "bind_address"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "bind_address"
                          },
                          "value": "0.0.0.0"
                        }
                      ]
                    }
                  ]
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "First run mkarv results/viewer ORIGINAL.json. Prepare a unique owned log parent. Outside the interface set TAFFISH_CONTAINER_BACKEND=docker and TAFFISH_DOCKER_RUN_ARGS=\"-p 127.0.0.1:8765:8000\"; for Podman use its corresponding backend and RUN_ARGS variable. Visit http://127.0.0.1:8765/. On a remote machine use ssh -N -L 8765:127.0.0.1:8765 user@server. Keep the foreground session and stop with Ctrl-C; do not use a PID-only service-manager claim. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8000
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 8765
                  },
                  {
                    "ref": {
                      "input": "url_host"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "0.0.0.0"
                  },
                  {
                    "ref": {
                      "input": "startup_timeout"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "log_file"
                    },
                    "value": "/tmp/owned-ataqv-session/http.log"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "http",
              "http-log"
            ],
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "apptainer",
            "label": "View using host-network loopback",
            "doc": "First generate the viewer, prepare the unique log parent, select TAFFISH_CONTAINER_BACKEND=apptainer and a free site-approved port. There is no Docker -p mapping. Explicitly bind 127.0.0.1 and browse/tunnel that same host port. This is documented invocation guidance, not a tested SIF/browser session.",
            "level": "basic",
            "kind": "analysis",
            "context": {
              "stdin": "unused",
              "doc": "This usage reads named resources or has no data input; stdin is unused."
            },
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "url_host"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "log_file"
              }
            ],
            "common": [
              {
                "input": "directory"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "log_file"
              }
            ],
            "rules": [
              {
                "key": "select-apptainer",
                "severity": "error",
                "doc": "Selected-usage requirement. These example settings are not defaults and are not automatically adopted.",
                "evidence": [
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "help"
                        },
                        "value": true
                      }
                    },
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
                        "input": "port"
                      }
                    }
                  ]
                }
              },
              {
                "key": "apptainer-display-port",
                "severity": "error",
                "doc": "Apptainer shares the host network; the shown host port must equal the selected listen port, or omit host_port to inherit it.",
                "evidence": [
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
                  "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
                  "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
                ],
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "different",
                    "refs": [
                      {
                        "input": "port"
                      },
                      {
                        "input": "host_port"
                      }
                    ]
                  }
                },
                "when": {
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
                  }
                }
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "First generate the viewer, prepare the unique log parent, select TAFFISH_CONTAINER_BACKEND=apptainer and a free site-approved port. There is no Docker -p mapping. Explicitly bind 127.0.0.1 and browse/tunnel that same host port. This is documented invocation guidance, not a tested SIF/browser session. All paths are illustrative backend-visible resources; prepare them first.",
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
                    "value": "results/viewer"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 8765
                  },
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 8765
                  },
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
                  },
                  {
                    "ref": {
                      "input": "log_file"
                    },
                    "value": "/tmp/owned-ataqv-session/http.log"
                  }
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "http",
              "http-log"
            ],
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Readable output",
            "doc": "Read stdout with stderr and exit status. CWL captures it in report.txt; it is not the original metrics JSON. A successful helper or existing file does not establish assay quality.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics",
            "doc": "Inspect diagnostics and actual artifact contents; failure can leave partial output. Historical package tests are not rerun by reading this description.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ]
          },
          {
            "key": "http",
            "label": "Foreground viewer session",
            "doc": "Read starting and then ready separately. The readiness probe validates the child banner plus HTTP 200 with exact index.html bytes, not browser charts/exports or reachability through a host mapping. SIGINT/SIGTERM traps intend exit 130/143 and kill/wait for the child, but no stopping marker is printed and cleanup has no timeout. This revision does not certify actual wrapper/container lifecycle.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "help"
                },
                "value": true
              }
            }
          },
          {
            "key": "http-log",
            "label": "HTTP log file",
            "doc": "Truncates log_file or default /tmp/ataqv-viewer.log before child start; stores request logs and server errors. Startup failure prints a tail. The file is not deleted by cleanup. Use a unique caller-owned path outside the served tree.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "pathFrom": {
              "input": "log_file"
            },
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_file"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "log_file"
                      },
                      "value": ""
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "default-log",
            "label": "Default HTTP log",
            "doc": "If log_file is omitted, truncates and retains /tmp/ataqv-viewer.log. This is not a private session directory and can conflict across sessions; choose a unique owned path.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/ataqv-viewer",
              "https://github.com/ParkerLab/ataqv/blob/15686234e707c3d779a8e45f39a390c29a8691f5/src/scripts/mkarv",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/taffish.toml",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docker/Dockerfile",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/src/main.taf"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "help"
                    },
                    "value": true
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "log_file"
                    }
                  }
                }
              ]
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "results": "partial",
          "bindings": "complete",
          "basis": "Complete for named common usages and supported bindings; file semantics and runtime conditions remain manual."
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
      "doc": "Invoke taf-ataqv --help with an empty CWL job. Read the help text shipped with ataqv 1.3.1-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-ataqv",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the help text shipped with ataqv 1.3.1-r1 in capture.stdout.",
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
          "doc": "Read the help text shipped with ataqv 1.3.1-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
            "doc": "Invoke taf-ataqv --help with an empty CWL job. Read the help text shipped with ataqv 1.3.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the help text shipped with ataqv 1.3.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the help text shipped with ataqv 1.3.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
      "doc": "Invoke taf-ataqv --version with an empty CWL job. Read the TAFFISH package identity for 1.3.1-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-ataqv",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 1.3.1-r1 in capture.stdout.",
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
          "doc": "Read the TAFFISH package identity for 1.3.1-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
            "doc": "Invoke taf-ataqv --version with an empty CWL job. Read the TAFFISH package identity for 1.3.1-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 1.3.1-r1 in capture.stdout.",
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
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 1.3.1-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
      "doc": "Invoke taf-ataqv --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-ataqv",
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
          "evidence": "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
            "doc": "Invoke taf-ataqv --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/docs/help.md",
              "https://github.com/taffish/ataqv/blob/19b31a6ab3a91fd944b2eefc0ff8a387bef2411d/target/taf-ataqv-v1.3.1-r1"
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
