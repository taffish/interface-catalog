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
  "taffish:entryBasis": "The release documents the CRAQ master command and four independently callable CRAQ scripts. The four scripts are addressed by their fixed paths in the tagged image. Host help, host version, compile-only and native help are distinct queries. Mapping tools and interpreters installed as dependencies have no independent forms here.",
  "taffish:app": {
    "repository": "https://github.com/taffish/craq",
    "name": "craq",
    "version": "1.10-r1",
    "command": "taf-craq"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Assess assembly quality with CRAQ",
      "doc": "Supply an uncompressed assembly FASTA plus long reads, short reads or both. The explicit taf-craq craq form, option-leading taf-craq -g and taf-craq -- -g reach the same program. With BAMs provide coordinate-sorted alignments and the matching filename.bam.bai beside each. Raw evidence is mapped in the release. If one named file is absent the other source alone can select a different route. Use distinct simple input basenames: the launcher stages links into its output directory and the native scripts use those names. Read the two reports, depth support and class-specific intervals together.",
      "baseCommand": [
        "taf-craq",
        "craq"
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
            "position": 1,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the assembly whose sequence names and coordinates will index the reports.\nValue: One readable, uncompressed nucleotide FASTA; use distinct first header words for sequence IDs.\nIf omitted: The analysis requires an assembly.\nConditions: Use names compatible with the alignments and their reference order. Use simple filenames that survive the release scripts' path handling.\nExample: Choose assembly.fa, with IDs tileA and tileB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--genome"
          }
        },
        {
          "id": "long_source",
          "label": "Long-read evidence",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-sms",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply single-molecule long-read evidence for structural and regional quality calls.\nValue: One coordinate-sorted BAM with its .bam.bai, or one raw FASTA/FASTQ, optionally gzip compressed. The suffix controls the route.\nIf omitted: Use the short-read-only pipeline if short evidence exists.\nConditions: A named BAM requires its adjacent .bam.bai even though the standalone LR stage can read an unindexed sorted BAM. Use the raw mapping preset only for raw data.\nExample: Select long.bam with long.bam.bai, or long.fq.gz for mapping.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sms",
            "long": "--sms_input"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "short_sources",
          "label": "Short-read alignment or ordered raw reads",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-ngs",
            "itemSeparator": ","
          },
          "doc": "Purpose: Supply NGS evidence to identify regional clipping and low coverage.\nValue: A one-item list for a sorted/indexed BAM or a single raw FASTA/FASTQ; provide both raw mates in order for paired input. Raw files can be gzipped.\nIf omitted: Use the long-read-only pipeline if long evidence exists.\nConditions: Two raw mates must exist and their paths must contain no commas. CRAQ receives one comma-delimited word. A BAM requires its adjacent .bam.bai and must be the only item.\nExample: Select short.fq.gz then mate.fq.gz for paired reads.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ngs",
            "long": "--ngs_input"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        },
        {
          "id": "outdir",
          "label": "New result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-D",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create a directory for staged links, evidence and the score report tree.\nValue: A new directory path; a simple relative name enables collection by all CWL ports.\nIf omitted: Create lowercase output in the working directory.\nConditions: The release rejects an existing path. Deeper or external paths need retrieval at their real location. Lowercase -d also selected this directory in the release probe; use --skewned_rate for depth skew.\nExample: Use checked and read checked/runAQI_out/out_final.Report.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D",
            "long": "--output_dir"
          }
        },
        {
          "id": "preset",
          "label": "Long-read mapping preset",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a preset to the bundled mapper when aligning raw long reads.\nValue: A native minimap2 preset name; the release guide uses map-hifi, map-pb or map-ont.\nIf omitted: Use map-hifi.\nConditions: BAM input skips mapping. The CRAQ option parser does not check a fixed list of presets.\nExample: Use map-hifi with long.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--map"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Filter alignments used to measure depth and clipping support.\nValue: Integer on the SAM MAPQ scale.\nIf omitted: Use 20.\nConditions: The short-read BAM stage may retain a long pure-match record of lower MAPQ; the downstream depth and clipping passes filter MAPQ again.\nExample: Use 21 when filtering the example alignments.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--mapq"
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
            "position": 7,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the number of threads supplied to the mapping and BAM commands.\nValue: Positive integer worker count.\nIf omitted: Use 10.\nConditions: Applies to the evidence-processing stages.\nExample: Use 1 for the small assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--thread"
          }
        },
        {
          "id": "long_clips",
          "label": "Long clipped-read count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-ln"
          },
          "doc": "Purpose: Set the minimum number of clipped alignments supporting a position in this evidence source.\nValue: Integer count of reads.\nIf omitted: Use 2.\nConditions: The long-read stage requires at least 1; the main parser accepts zero and can finish without a score.\nExample: Use 3 for this source.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ln",
            "long": "--min_sms_clip_num"
          }
        },
        {
          "id": "long_depth",
          "label": "Assumed long-read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-avgl"
          },
          "doc": "Purpose: Set the expected read depth used by the candidate filter and its high-depth bound.\nValue: Average coverage in read-depth units, not percent.\nIf omitted: Use 100.\nConditions: Set this for its matching evidence source. The main front end checks positivity before processing.\nExample: Use 35 for the coverage filter.",
          "taffish:cli": {
            "origin": "local",
            "short": "-avgl",
            "long": "--sms_coverage"
          }
        },
        {
          "id": "long_rate",
          "label": "Long clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-lf"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.75.\nConditions: The main parser accepts any positive value for long reads; a value above one can exclude ordinary candidates.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lf",
            "long": "--sms_clip_coverRate"
          }
        },
        {
          "id": "short_clips",
          "label": "Short clipped-read count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-sn"
          },
          "doc": "Purpose: Set the minimum number of clipped alignments supporting a position in this evidence source.\nValue: Integer count of reads.\nIf omitted: Use 2.\nConditions: Zero is accepted for short-read candidates; final fraction and depth filters still apply.\nExample: Use 3 for this source.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sn",
            "long": "--min_ngs_clip_num"
          }
        },
        {
          "id": "short_depth",
          "label": "Assumed short-read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-avgs"
          },
          "doc": "Purpose: Set the expected read depth used by the candidate filter and its high-depth bound.\nValue: Average coverage in read-depth units, not percent.\nIf omitted: Use 100.\nConditions: Set this for its matching evidence source. The main front end checks positivity before processing.\nExample: Use 35 for the coverage filter.",
          "taffish:cli": {
            "origin": "local",
            "short": "-avgs",
            "long": "--ngs_coverage"
          }
        },
        {
          "id": "short_rate",
          "label": "Short clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-sf"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.75.\nConditions: The main parser requires a value greater than zero through one inclusive.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sf",
            "long": "--ngs_clip_coverRate"
          }
        },
        {
          "id": "he_low",
          "label": "Lower heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-hmin"
          },
          "doc": "Purpose: Set the lower clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.4.\nConditions: A biologically interpretable interval places the lower limit below the upper. The front end accepts reversed bounds.\nExample: Use 0.3 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-hmin",
            "long": "--he_min"
          }
        },
        {
          "id": "he_high",
          "label": "Upper heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-hmax"
          },
          "doc": "Purpose: Set the upper clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.6.\nConditions: A biologically interpretable interval places the lower limit below the upper. The front end accepts reversed bounds.\nExample: Use 0.65 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-hmax",
            "long": "--he_max"
          }
        },
        {
          "id": "window",
          "label": "Regional reporting window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-rw"
          },
          "doc": "Purpose: Group events by position into windows for out_regional.Report and its bedGraph.\nValue: Positive window and step size in bases.\nIf omitted: Use 500000.\nConditions: The reporting program divides by this size. A small assembly may have a single window per contig; inspect the actual endpoint of the last window.\nExample: Use 1500 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rw",
            "long": "--regional_window"
          }
        },
        {
          "id": "normalize",
          "label": "Error normalization window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-nw"
          },
          "doc": "Purpose: Group nearby events for summary rates. Successive events from the same class in a bin receive decreasing weights.\nValue: Size in bases for the normalization bins, separate from the regional report windows.\nIf omitted: Use the integer part of 0.0001 times total assembly length.\nConditions: In the main command a supplied nonpositive value also selects the computed value. Assemblies shorter than 10000 bases need an explicit positive value for meaningful binning.\nExample: Use 250 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nw",
            "long": "--norm_window"
          }
        },
        {
          "id": "gap_length",
          "label": "Minimum assembly gap length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-mgs"
          },
          "doc": "Purpose: Filter runs of N before gap events enter the error classification.\nValue: Run length in assembly bases.\nIf omitted: Use 10.\nConditions: Gap processing also treats sequence boundaries specially. Read the interval calls for the reported coordinate.\nExample: Use 11 bases to distinguish the two artificial gaps.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mgs",
            "long": "--min_gap_size"
          }
        },
        {
          "id": "gap_model",
          "label": "Gap classification model",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-gm"
          },
          "doc": "Purpose: Choose which error class receives gap evidence during processing.\nValue: Use integer 1 for the regional model or 2 for the structural model.\nIf omitted: Use 1.\nConditions: The main program maps other integers back to 1. Downstream merging and evidence affect the events that actually survive.\nExample: Use 2 when assessing the structural-gap model.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gm",
            "long": "--gapmodel"
          }
        },
        {
          "id": "skew",
          "label": "Local long-read depth asymmetry",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--skewned_rate"
          },
          "doc": "Purpose: Set the permitted depth skew used when evaluating short-read calls against long-read depth in the joint assessment.\nValue: Numeric asymmetry threshold; 0.22 means a ratio threshold of 0.22.\nIf omitted: Use 0.1.\nConditions: Use the full spelling --skewned_rate on the main command. Its short -d is parsed as the output directory. Single-source main runs do not forward the skew parameter.\nExample: Use 0.22 with both evidence sources.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skewned_rate"
          }
        },
        {
          "id": "breaks",
          "label": "Write split assembly fragments",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-b"
          },
          "doc": "Purpose: Request an additional FASTA split at the structural breakpoints accepted by CRAQ.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: The joint and long-read routes can write out_correct.fa. The short-only main route does not pass this switch.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--break"
          }
        },
        {
          "id": "regions",
          "label": "Search for extended error regions",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-ser"
          },
          "doc": "Purpose: Use local evidence to locate a region around putative breakpoints.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use T.\nConditions: The evidence mode determines which class and coordinate convention the native code can report.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ser",
            "long": "--error_region"
          }
        },
        {
          "id": "plot",
          "label": "Draw a circular plot",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-pl"
          },
          "doc": "Purpose: Render the position and regional score tracks into out_circos.pdf.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: The standalone script needs a readable ID list when plotting; the main command falls back to the size table.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pl",
            "long": "--plot"
          }
        },
        {
          "id": "plot_ids",
          "label": "Scaffolds to draw",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict the circular figure to selected assembly IDs.\nValue: A text list with the exact scaffold name in column one; the assembly size table can serve as the list.\nIf omitted: The main command uses its generated seq.size when the path is absent or unreadable.\nConditions: Used by the drawing step; it does not select rows for the main score table.\nExample: Use ids.tsv to draw tileA.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ids",
            "long": "--plot_ids"
          }
        },
        {
          "id": "small_indels",
          "label": "Write short indel evidence",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-snv"
          },
          "doc": "Purpose: Collect small insertion/deletion support and emit additional native evidence tables.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: Inspect out_final_indel.err and out_final_indel.het under LRout in a standalone long-read stage, or under runAQI_out/locER_out in the final aggregation. Short-only mode can write the tables directly. Read the files to determine whether calls are present. Standalone AQI requires matching preparatory products.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-snv",
            "long": "--report_snv"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native progress, selected inputs, thresholds and printed child commands. Scored records are in the output directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "summaries",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Final and regional tabular reports",
          "doc": "Final and regional tabular reports under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/*_final.Report",
              "*/runAQI_out/out_regional.Report"
            ]
          }
        },
        {
          "id": "calls",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Error, heterozygosity and low-coverage intervals",
          "doc": "Error, heterozygosity and low-coverage intervals under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/locER_out/*.bed",
              "*/runAQI_out/strER_out/*.bed"
            ]
          }
        },
        {
          "id": "region_track",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Regional score track",
          "doc": "Regional score track under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/out_regional.AQI.bdg"
            ]
          }
        },
        {
          "id": "plot_file",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Requested circular plot",
          "doc": "Requested circular plot under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/out_circos.pdf"
            ]
          }
        },
        {
          "id": "split_fasta",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Requested breakpoint-split assembly",
          "doc": "Requested breakpoint-split assembly under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/out_correct.fa"
            ]
          }
        },
        {
          "id": "indels",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Short-indel evidence when produced",
          "doc": "Short-indel evidence when produced under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/runAQI_out/locER_out/out_final_indel.*"
            ]
          }
        },
        {
          "id": "long_directory",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Long-read stage evidence",
          "doc": "Long-read stage evidence under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/LRout"
            ]
          }
        },
        {
          "id": "short_directory",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Short-read stage evidence",
          "doc": "Short-read stage evidence under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "*/SRout"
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
          "doc": "Native progress, selected inputs, thresholds and printed child commands. Scored records are in the output directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The named report, interval, track, optional products and available evidence directories are collected at the documented depth. For a deeper or external main output path retrieve the native files at that location. Inspect stderr and unexpected partial products separately."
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
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "outdir"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "The worker thread count must be at least one.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "long_clips-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "long_clips"
              },
              "value": 0
            },
            "doc": "The native front end rejects negative long-read clip counts.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_clips"
              }
            }
          },
          {
            "key": "usable-long-clip-count",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "long_clips"
              },
              "value": 1
            },
            "doc": "The invoked long-read stage requires at least one clipped read to produce a usable report.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_source"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_clips"
                  }
                }
              ]
            }
          },
          {
            "key": "long_depth-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "long_depth"
              },
              "value": 0
            },
            "doc": "Main CRAQ requires positive expected coverage.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_depth"
              }
            }
          },
          {
            "key": "long_rate-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "long_rate"
              },
              "value": 0
            },
            "doc": "The main parser requires a positive clipping ratio.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_rate"
              }
            }
          },
          {
            "key": "short_clips-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "short_clips"
              },
              "value": 0
            },
            "doc": "The short-read stage requires a clip count of at least 0.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_clips"
              }
            }
          },
          {
            "key": "short_depth-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "short_depth"
              },
              "value": 0
            },
            "doc": "Main CRAQ requires positive expected coverage.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_depth"
              }
            }
          },
          {
            "key": "short_rate-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "short_rate"
              },
              "value": 0
            },
            "doc": "The main parser requires a positive clipping ratio.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_rate"
              }
            }
          },
          {
            "key": "short_rate-bound-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "short_rate"
              },
              "value": 1
            },
            "doc": "The short-read clipping ratio must be at most one.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_rate"
              }
            }
          },
          {
            "key": "window-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "window"
              },
              "value": 0
            },
            "doc": "Window arithmetic requires a positive regional step.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window"
              }
            }
          },
          {
            "key": "gap_length-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "gap_length"
              },
              "value": 0
            },
            "doc": "A minimum gap length cannot be negative.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "gap_length"
              }
            }
          },
          {
            "key": "skew-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "skew"
              },
              "value": 0
            },
            "doc": "A negative skew is rejected.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "skew"
              }
            }
          },
          {
            "key": "skew-bound-lt",
            "severity": "error",
            "assert": {
              "op": "lt",
              "ref": {
                "input": "skew"
              },
              "value": 1
            },
            "doc": "The main command rejects a skew of one or more.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "skew"
              }
            }
          },
          {
            "key": "assembly-required",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "genome"
              }
            },
            "doc": "Supply the matching uncompressed assembly.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "at-least-one-source",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_source"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_sources"
                  }
                }
              ]
            },
            "doc": "Supply long evidence or short evidence or both.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "one-or-two-short",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "short_sources"
              },
              "min": 1,
              "max": 2
            },
            "doc": "Supply exactly one BAM or one or two raw read files.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_sources"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "joint-bams",
            "label": "Combine long and short alignments",
            "doc": "Use the assembly and both compatible coordinate-sorted BAM files with adjacent indexes. Both evidence directories and both report tables are created.",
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
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "threads"
              },
              {
                "input": "outdir"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the assembly and both compatible coordinate-sorted BAM files with adjacent indexes. Both evidence directories and both report tables are created.",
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
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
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
                "key": "windows",
                "doc": "Inspect 1500-base windows under checked.",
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
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  }
                ]
              },
              {
                "key": "thresholds",
                "doc": "Read the accepted numeric gates and fallback gap model in the parameter echo.",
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
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "gap_model"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": 24
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": 31
                  },
                  {
                    "ref": {
                      "input": "he_low"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "he_high"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "long_clips"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "short_clips"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "long_rate"
                    },
                    "value": 1.15
                  },
                  {
                    "ref": {
                      "input": "short_rate"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 21
                  }
                ]
              },
              {
                "key": "mixed-long-reads",
                "doc": "Map the raw long reads and reuse the short-read BAM and its index.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joint-bams",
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
                            "input": "long_source"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_sources"
                          }
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "short_sources"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/default-out",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "joint-raw-paired",
            "label": "Map long reads and both short-read mates",
            "doc": "Choose the raw long reads and the two ordered mate files. CRAQ maps the inputs, then generates the joint report tree. In mixed-input jobs either evidence source can already be aligned.",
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
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "preset"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the raw long reads and the two ordered mate files. CRAQ maps the inputs, then generates the joint report tree. In mixed-input jobs either evidence source can already be aligned.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fq.gz"
                      },
                      {
                        "class": "File",
                        "location": "mate.fq.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "map-hifi"
                  }
                ]
              },
              {
                "key": "mixed-short-mates",
                "doc": "Reuse an indexed long-read BAM while mapping both short-read mates.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fq"
                      },
                      {
                        "class": "File",
                        "location": "mate.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joint-raw-paired",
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
                            "input": "long_source"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_sources"
                          }
                        }
                      ]
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "short_sources"
                      },
                      "min": 2,
                      "max": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/joint-raw-pair",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "long-only",
            "label": "Assess from long reads alone",
            "doc": "Give one indexed BAM or raw long-read file. Read LRout and the structural and regional reports. The short-read evidence directory is absent.",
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
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "long_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one indexed BAM or raw long-read file. Read LRout and the structural and regional reports. The short-read evidence directory is absent.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Map the raw long reads before scoring.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.fq"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-long-only",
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
                            "input": "long_source"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "short_sources"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/long-bam",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "short-only",
            "label": "Assess from short reads alone",
            "doc": "Give one indexed BAM or one raw read file. Read SRout and locER_out. A printed zero structural rate and S-AQI of 100 do not establish structural coverage in this mode.",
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
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "long_source"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "short_sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one indexed BAM or one raw read file. Read SRout and locER_out. A printed zero structural rate and S-AQI of 100 do not establish structural coverage in this mode.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Map one unpaired short-read file.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-only",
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
                            "input": "short_sources"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "long_source"
                        }
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "short_sources"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/short-bam",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "short-paired",
            "label": "Assess from paired short reads",
            "doc": "Supply the two corresponding raw files in mate order without long evidence. Inspect the short-read depth and regional calls.",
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
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "long_source"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "short_sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the two corresponding raw files in mate order without long evidence. Inspect the short-read depth and regional calls.",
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
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.fq"
                      },
                      {
                        "class": "File",
                        "location": "mate.fq"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-paired",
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
                            "input": "short_sources"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "long_source"
                        }
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "short_sources"
                      },
                      "min": 2,
                      "max": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/short-pair",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "plot-and-break",
            "label": "Draw the score tracks and write split fragments",
            "doc": "For a joint run supply both read sources, enable the circular plot and breakpoint splitting, and inspect the optional PDF, FASTA and calls in runAQI_out.",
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
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "skew"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "breaks"
              },
              {
                "input": "small_indels"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "long_source"
              },
              {
                "input": "short_sources"
              },
              {
                "input": "threads"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "outdir"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "skew"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "breaks"
              },
              {
                "input": "small_indels"
              },
              {
                "input": "plot_ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For a joint run supply both read sources, enable the circular plot and breakpoint splitting, and inspect the optional PDF, FASTA and calls in runAQI_out.",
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
                      "input": "long_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "short.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "checked"
                  },
                  {
                    "ref": {
                      "input": "gap_model"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "gap_length"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "skew"
                    },
                    "value": 0.22
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": "F"
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "T"
                  },
                  {
                    "ref": {
                      "input": "breaks"
                    },
                    "value": "T"
                  },
                  {
                    "ref": {
                      "input": "small_indels"
                    },
                    "value": "T"
                  },
                  {
                    "ref": {
                      "input": "plot_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "ids.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plot-and-break",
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
                              "op": "defined",
                              "ref": {
                                "input": "genome"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "long_source"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "short_sources"
                              }
                            }
                          ]
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "short_sources"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "plot"
                      },
                      "value": "T"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "breaks"
                      },
                      "value": "T"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/default-other-gap",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native progress, selected inputs, thresholds and printed child commands. Scored records are in the output directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "metrics",
            "label": "Read the two score reports",
            "doc": "In runAQI_out/out_final.Report read the Genome or contig row. Covered.Rate and Low-confident.Rate are fractions. Avg.CRE and Avg.CSE are normalized event rates per million bases with R-AQI (100 times exp(-Avg.CRE/10)) and S-AQI (100 times exp(-Avg.CSE)) in parentheses. Per-contig rates use effective bases; the Genome row aggregates the selected contig spans. Read seq.size and LRout/LR_eff.size when long evidence is available, SRout/SR_eff.size for short-only runs. A higher score means fewer events under this model. In out_regional.Report inspect the contig, start, end and separate counts; window AQI is 100 times exp(-(CRE + 10*CSE)/10). A window with no counted calls scores 100; the terminal end can be contig length plus one. Read out_regional.AQI.bdg for the matching track.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "intervals",
            "label": "Locate calls and low-coverage intervals",
            "doc": "Under runAQI_out inspect locER_out/out_final.CRE.bed and .CRH.bed, plus strER_out/out_final.CSE.bed and .CSH.bed when long-read evidence is available. Read the reported locus ID as well as the displayed interval: some release coordinates are identical or extend past a contig end. The low-coverage file is strER_out/out_low_coverage.bed with long reads and locER_out/out_low_coverage.bed in short-only mode. A missing product and a present empty file convey different evidence.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "optional-products",
            "label": "Inspect requested follow-up products",
            "doc": "When plotting succeeds, read runAQI_out/out_circos.pdf. In routes with structural evidence, break=T requests runAQI_out/out_correct.fa; small-indel mode can emit locER_out/out_final_indel.err and .het. Check file contents and stderr as well as native exit status.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "id": "#sequence-sizes",
      "class": "CommandLineTool",
      "label": "Measure the assembly sequence lengths",
      "doc": "Read the assembly FASTA. Save stdout as assembly.size for the public stages. The first header word identifies a sequence; the script writes IDs in lexical order.",
      "baseCommand": [
        "taf-craq",
        "perl",
        "/opt/craq/src/fetch_size.pl"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "FASTA to measure",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Sum sequence-line lengths by the first word after each FASTA header.\nValue: A readable plain-text FASTA. Repeated first words are combined; an empty record with no sequence lines has no size row.\nIf omitted: With no filename the script prints usage and exits one.\nConditions: An unreadable filename can yield no data rows without an error exit. The script prints IDs in lexical order.\nExample: Select assembly.fa and check the tileA and tileB rows."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Two tab-separated columns, sequence ID and length in bases. CWL saves this table in capture.stdout.",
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
          "doc": "Two tab-separated columns, sequence ID and length in bases. CWL saves this table in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrong argument count prints usage and exits 1. A nonexistent filename can yield empty stdout with status zero; check IDs and lengths."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "sizes",
            "label": "Create a sequence size table",
            "doc": "Give the assembly FASTA. Retain the two-column stdout file for the corresponding LR, SR and AQI stages.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              }
            ],
            "common": [
              {
                "input": "genome"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the assembly FASTA. Retain the two-column stdout file for the corresponding LR, SR and AQI stages.",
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
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sizes",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "genome"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/size",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Two tab-separated columns, sequence ID and length in bases. CWL saves this table in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrong argument count prints usage and exits 1. A nonexistent filename can yield empty stdout with status zero; check IDs and lengths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "id": "#long-stage",
      "class": "CommandLineTool",
      "label": "Prepare long-read evidence",
      "doc": "Use this standalone release stage with the matching FASTA and two-column size table. Run in a writable working directory without LRout. The new LRout directory contains evidence required intact by a later standalone AQI call.",
      "baseCommand": [
        "taf-craq",
        "bash",
        "/opt/craq/src/runLR.sh"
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
            "position": 1,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the assembly whose sequence names and coordinates will index the reports.\nValue: One readable, uncompressed nucleotide FASTA; use distinct first header words for sequence IDs.\nIf omitted: The analysis requires an assembly.\nConditions: Use names compatible with the alignments and their reference order. Use simple filenames that survive the release scripts' path handling.\nExample: Choose assembly.fa, with IDs tileA and tileB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "sizes",
          "label": "Assembly size table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-z",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the coordinate limits for the assembly being evaluated.\nValue: Two whitespace-separated columns, contig ID and exact length in bases. Use fetch_size.pl on the same assembly.\nIf omitted: The stage stops at its file check.\nConditions: The table and all evidence files must refer to the same contigs.\nExample: Use assembly.size produced from assembly.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "bam",
          "label": "Coordinate-sorted long-read BAM",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Start from prealigned long reads.\nValue: One sorted BAM file.\nIf omitted: For raw reads use the raw-basename field instead.\nConditions: This stage creates a new index for its filtered BAM and accepts a sorted source without an input .bai.\nExample: Select long.bam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1"
          }
        },
        {
          "id": "raw_names",
          "label": "Long-read filenames in the working directory",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-1",
            "itemSeparator": ","
          },
          "doc": "Purpose: Map one or more raw files from the current working directory before merging and filtering.\nValue: One or more simple basenames of readable FASTA/FASTQ files, including .gz, joined as one comma-delimited word.\nIf omitted: For aligned evidence use the BAM field instead.\nConditions: Place these files in the stage working directory with the exact basenames. The release embeds each name inside a temporary path and can exit zero with empty effective size if given an absolute raw path. Automatic raw-file staging is outside this binding.\nExample: Use long.fq.gz, or the ordered basenames long.fq and other.fq when both files are present.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1"
          }
        },
        {
          "id": "preset",
          "label": "Long-read mapping preset",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass a preset to the bundled mapper when aligning raw long reads.\nValue: A native minimap2 preset name; the release guide uses map-hifi, map-pb or map-ont.\nIf omitted: Use map-hifi.\nConditions: BAM input skips mapping. The CRAQ option parser does not check a fixed list of presets.\nExample: Use map-hifi with long.fq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Filter alignments used to measure depth and clipping support.\nValue: Integer on the SAM MAPQ scale.\nIf omitted: Use 20.\nConditions: Long-read BAMs are filtered at this MAPQ before depth and clipping are computed.\nExample: Use 21 when filtering the example alignments.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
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
            "position": 7,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the number of threads supplied to the mapping and BAM commands.\nValue: Positive integer worker count.\nIf omitted: Use 5.\nConditions: Applies to the evidence-processing stages.\nExample: Use 1 for the small assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "long_clips",
          "label": "Long clipped-read count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-m"
          },
          "doc": "Purpose: Set the minimum number of clipped alignments supporting a position in this evidence source.\nValue: Integer count of reads.\nIf omitted: Use 2.\nConditions: The long-read stage requires at least 1; the main parser accepts zero and can finish without a score.\nExample: Use 3 for this source.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "long_depth",
          "label": "Assumed long-read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-a"
          },
          "doc": "Purpose: Set the expected read depth used by the candidate filter and its high-depth bound.\nValue: Average coverage in read-depth units, not percent.\nIf omitted: Use 100.\nConditions: Set this for its matching evidence source. The main front end checks positivity before processing.\nExample: Use 35 for the coverage filter.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "long_rate",
          "label": "Long clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.65.\nConditions: The per-stage filters also use depth and the heterozygous fraction bounds.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "he_low",
          "label": "Lower heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-f"
          },
          "doc": "Purpose: Set the lower clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.4.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.3 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "he_high",
          "label": "Upper heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-h"
          },
          "doc": "Purpose: Set the upper clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.6.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.65 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "spacing",
          "label": "Long-read breakpoint neighborhood",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the search distance used when comparing neighboring clipping positions in candidate structural calls.\nValue: Distance in bases.\nIf omitted: Use 50000.\nConditions: This spelling belongs to runLR.sh; the main front end passes 50000 to this step.\nExample: Use 10000 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "small_indels",
          "label": "Write short indel evidence",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-v"
          },
          "doc": "Purpose: Collect small insertion/deletion support and emit additional native evidence tables.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: Inspect out_final_indel.err and out_final_indel.het under LRout in a standalone long-read stage, or under runAQI_out/locER_out in the final aggregation. Short-only mode can write the tables directly. Read the files to determine whether calls are present. Standalone AQI requires matching preparatory products.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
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
          "doc": "Stage progress and input checks. Inspect the full LRout directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "evidence_directory",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Full LRout evidence directory",
          "doc": "Full LRout evidence directory under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "LRout"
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
          "doc": "Stage progress and input checks. Inspect the full LRout directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Raw-read files named by basename must also be present in the stage working directory; this form binds the names and can stage the aligned BAM route directly."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "sizes"
              },
              {
                "input": "bam"
              },
              {
                "input": "raw_names"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "spacing"
              },
              {
                "input": "small_indels"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-long-input",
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
                        "input": "bam"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "raw_names"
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
                        "input": "raw_names"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "bam"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose an aligned BAM or raw filenames.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "nonempty-raw",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "raw_names"
              },
              "min": 1
            },
            "doc": "A raw mapping job needs at least one filename.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw_names"
              }
            }
          },
          {
            "key": "stage-reference",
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
                    "input": "sizes"
                  }
                }
              ]
            },
            "doc": "Supply the assembly and its matching size table.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "threads-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "The worker thread count must be at least one.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "long_clips-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "long_clips"
              },
              "value": 1
            },
            "doc": "The long-read stage requires a clip count of at least 1.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_clips"
              }
            }
          },
          {
            "key": "he_low-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "he_low"
              },
              "value": 0
            },
            "doc": "The stage rejects a negative lower heterozygous cutoff.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "he_low"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "aligned",
            "label": "Filter a sorted long-read BAM",
            "doc": "Keep the complete new LRout and read LR_eff.size to check that usable long-read evidence remains.",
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
                "input": "sizes"
              },
              {
                "input": "bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "raw_names"
              },
              {
                "input": "preset"
              },
              {
                "input": "mapq"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "spacing"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "bam"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep the complete new LRout and read LR_eff.size to check that usable long-read evidence remains.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "long.bam"
                    }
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
            "rules": [
              {
                "key": "select-aligned",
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
                        "input": "sizes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bam"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "stage-files"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/lr-bam",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "raw",
            "label": "Map long reads by basename",
            "doc": "Place the named raw file in the new job's working directory. A comma-separated list can name multiple local inputs. Read LRout after mapping.",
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
                "input": "sizes"
              },
              {
                "input": "raw_names"
              },
              {
                "input": "threads"
              },
              {
                "input": "preset"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "mapq"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "spacing"
              },
              {
                "input": "small_indels"
              },
              {
                "input": "bam"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "raw_names"
              },
              {
                "input": "threads"
              },
              {
                "input": "preset"
              },
              {
                "input": "long_clips"
              },
              {
                "input": "mapq"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "spacing"
              },
              {
                "input": "small_indels"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place the named raw file in the new job's working directory. A comma-separated list can name multiple local inputs. Read LRout after mapping.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_names"
                    },
                    "value": [
                      "long.fq.gz"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "preset"
                    },
                    "value": "map-hifi"
                  },
                  {
                    "ref": {
                      "input": "long_clips"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "he_low"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "he_high"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "long_rate"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": 35
                  },
                  {
                    "ref": {
                      "input": "spacing"
                    },
                    "value": 10000
                  },
                  {
                    "ref": {
                      "input": "small_indels"
                    },
                    "value": "T"
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Map the two working-directory basenames together.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "raw_names"
                    },
                    "value": [
                      "long.fq",
                      "other.fq"
                    ]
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
            "rules": [
              {
                "key": "select-raw",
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
                        "input": "sizes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "raw_names"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "stage-files"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/lr-raw",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stage progress and input checks. Inspect the full LRout directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "stage-files",
            "label": "Inspect and retain the complete LRout directory",
            "doc": "Read LR_sort.bam and .bam.bai, LR_sort.depth (sequence, one-based position, depth), LR_eff.size (positions with depth at least two) and LR_putative.SE.SH under LRout. Empty call tables are possible. Preserve the auxiliary tables alongside them for standalone AQI.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "id": "#short-stage",
      "class": "CommandLineTool",
      "label": "Prepare short-read evidence",
      "doc": "Use this standalone release stage with the matching FASTA and two-column size table. Run in a writable working directory without SRout. The new SRout directory contains evidence required intact by a later standalone AQI call.",
      "baseCommand": [
        "taf-craq",
        "bash",
        "/opt/craq/src/runSR.sh"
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
            "position": 1,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the assembly whose sequence names and coordinates will index the reports.\nValue: One readable, uncompressed nucleotide FASTA; use distinct first header words for sequence IDs.\nIf omitted: The analysis requires an assembly.\nConditions: Use names compatible with the alignments and their reference order. Use simple filenames that survive the release scripts' path handling.\nExample: Choose assembly.fa, with IDs tileA and tileB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "sizes",
          "label": "Assembly size table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-z",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the coordinate limits for the assembly being evaluated.\nValue: Two whitespace-separated columns, contig ID and exact length in bases. Use fetch_size.pl on the same assembly.\nIf omitted: The stage stops at its file check.\nConditions: The table and all evidence files must refer to the same contigs.\nExample: Use assembly.size produced from assembly.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "first",
          "label": "Short BAM or first read file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply a sorted short-read BAM or the first raw read file.\nValue: A BAM, FASTA or FASTQ; raw read files may be gzip-compressed.\nIf omitted: The stage cannot produce usable evidence without the first input.\nConditions: The BAM branch ignores a second raw file; use -2 only when the first input consists of reads.\nExample: Use short.bam or short.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "short": "-1"
          }
        },
        {
          "id": "second",
          "label": "Second short-read mate",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map paired raw reads by supplying the matching second file.\nValue: One FASTA/FASTQ file matching the mate order of the first, optionally gzip-compressed.\nIf omitted: Process a single raw file, or the supplied BAM.\nConditions: An absent second raw path may produce a single-end run with a warning. Require both real paths when pairing is intended.\nExample: Select mate.fq.gz with short.fq.gz.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Filter alignments used to measure depth and clipping support.\nValue: Integer on the SAM MAPQ scale.\nIf omitted: Use 20.\nConditions: The short-read BAM stage may retain a long pure-match record of lower MAPQ; the downstream depth and clipping passes filter MAPQ again.\nExample: Use 21 when filtering the example alignments.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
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
            "position": 6,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the number of threads supplied to the mapping and BAM commands.\nValue: Positive integer worker count.\nIf omitted: Use 5.\nConditions: Applies to the evidence-processing stages.\nExample: Use 1 for the small assembly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "short_clips",
          "label": "Short clipped-read count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-m"
          },
          "doc": "Purpose: Set the minimum number of clipped alignments supporting a position in this evidence source.\nValue: Integer count of reads.\nIf omitted: Use 2.\nConditions: Zero is accepted for short-read candidates; final fraction and depth filters still apply.\nExample: Use 3 for this source.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "short_depth",
          "label": "Assumed short-read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-a"
          },
          "doc": "Purpose: Set the expected read depth used by the candidate filter and its high-depth bound.\nValue: Average coverage in read-depth units, not percent.\nIf omitted: Use 100.\nConditions: Set this for its matching evidence source. The main front end checks positivity before processing.\nExample: Use 35 for the coverage filter.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "short_rate",
          "label": "Short clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.75.\nConditions: The per-stage filters also use depth and the heterozygous fraction bounds.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "he_low",
          "label": "Lower heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-f"
          },
          "doc": "Purpose: Set the lower clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.25.\nConditions: Short-step source initializes 0.25; the main front end passes its own 0.4 default.\nExample: Use 0.3 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "he_high",
          "label": "Upper heterozygous clipping bound",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-h"
          },
          "doc": "Purpose: Set the upper clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.6.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.65 for this boundary.",
          "taffish:cli": {
            "origin": "local",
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
          "doc": "Stage progress and input checks. Inspect the full SRout directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "evidence_directory",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Full SRout evidence directory",
          "doc": "Full SRout evidence directory under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "SRout"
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
          "doc": "Stage progress and input checks. Inspect the full SRout directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "mapq"
              },
              {
                "input": "threads"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "first-input",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "first"
              }
            },
            "doc": "Supply the first short-read input.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "stage-reference",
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
                    "input": "sizes"
                  }
                }
              ]
            },
            "doc": "Supply the assembly and its matching size table.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "threads-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "The worker thread count must be at least one.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "short_clips-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "short_clips"
              },
              "value": 0
            },
            "doc": "The short-read stage requires a clip count of at least 0.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "short_clips"
              }
            }
          },
          {
            "key": "he_low-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "he_low"
              },
              "value": 0
            },
            "doc": "The stage rejects a negative lower heterozygous cutoff.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "he_low"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "aligned",
            "label": "Filter a sorted short-read BAM",
            "doc": "Use a coordinate-sorted short-read BAM. Retain the resulting SRout for joint scoring.",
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
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "threads"
              },
              {
                "input": "second"
              },
              {
                "input": "mapq"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a coordinate-sorted short-read BAM. Retain the resulting SRout for joint scoring.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "short.bam"
                    }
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
            "rules": [
              {
                "key": "select-aligned",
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
                            "input": "sizes"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "second"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "stage-files"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/sr-bam",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "single",
            "label": "Map unpaired short reads",
            "doc": "Give one raw file and inspect depth and candidate locations under SRout.",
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
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "threads"
              },
              {
                "input": "second"
              },
              {
                "input": "mapq"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one raw file and inspect depth and candidate locations under SRout.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "short.fq"
                    }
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
                            "input": "genome"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sizes"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first"
                          }
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "second"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "stage-files"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/sr-single",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "paired",
            "label": "Map both short-read mates",
            "doc": "Supply two separate options to this stage. Read SRout/SR_sort.depth and SR_putative.RE.RH.",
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
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "threads"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "mapq"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "short_depth"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "threads"
              },
              {
                "input": "short_clips"
              },
              {
                "input": "mapq"
              },
              {
                "input": "he_low"
              },
              {
                "input": "he_high"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "short_depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply two separate options to this stage. Read SRout/SR_sort.depth and SR_putative.RE.RH.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "short.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": {
                      "class": "File",
                      "location": "mate.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "short_clips"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 21
                  },
                  {
                    "ref": {
                      "input": "he_low"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "he_high"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "short_rate"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": 35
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
                            "input": "genome"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "sizes"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "first"
                          }
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "second"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "stage-files"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/sr-pair",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stage progress and input checks. Inspect the full SRout directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "stage-files",
            "label": "Inspect and retain the complete SRout directory",
            "doc": "Read SR_sort.bam and .bam.bai, SR_sort.depth (sequence, one-based position, depth), SR_eff.size (positions with depth at least two) and SR_putative.RE.RH under SRout. Empty call tables are possible. Preserve the auxiliary tables alongside them for standalone AQI.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "id": "#aqi-stage",
      "class": "CommandLineTool",
      "label": "Score previously prepared joint evidence",
      "doc": "Run in a private writable working directory containing working copies of the complete matching LRout and SRout from the two public stages. Also supply the seven named files. Additional inputs are opened by fixed relative names, some temporary files are deleted, and small-indel artifacts can be moved. A bare CWL working directory with just the seven named inputs can return zero and a partial report. Prepare the directory explicitly and inspect stderr and the products.",
      "baseCommand": [
        "taf-craq",
        "bash",
        "/opt/craq/src/runAQI.sh"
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
            "position": 1,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the assembly whose sequence names and coordinates will index the reports.\nValue: One readable, uncompressed nucleotide FASTA; use distinct first header words for sequence IDs.\nIf omitted: The analysis requires an assembly.\nConditions: Use names compatible with the alignments and their reference order. Use simple filenames that survive the release scripts' path handling.\nExample: Choose assembly.fa, with IDs tileA and tileB.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "sizes",
          "label": "Assembly size table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-z",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the coordinate limits for the assembly being evaluated.\nValue: Two whitespace-separated columns, contig ID and exact length in bases. Use fetch_size.pl on the same assembly.\nIf omitted: The stage stops at its file check.\nConditions: The table and all evidence files must refer to the same contigs.\nExample: Use assembly.size produced from assembly.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "effective",
          "label": "Effective long-read size",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply effective long-read size to the joint scoring step.\nValue: Two columns per contig, ID and number of bases with long-read depth at least two.\nIf omitted: The stage stops if the named file is absent.\nConditions: Keep the complete LRout and SRout working copies from those same runs in the process working directory.\nExample: Use LRout/LR_eff.size.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e"
          }
        },
        {
          "id": "short_calls",
          "label": "Short-read candidates",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply short-read candidates to the joint scoring step.\nValue: Candidate regional error and heterozygous clipping positions from runSR.sh.\nIf omitted: The stage stops if the named file is absent.\nConditions: Keep the complete LRout and SRout working copies from those same runs in the process working directory.\nExample: Use SRout/SR_putative.RE.RH.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "long_calls",
          "label": "Long-read candidates",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-C",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply long-read candidates to the joint scoring step.\nValue: Candidate structural error and heterozygous clipping positions from runLR.sh.\nIf omitted: The stage stops if the named file is absent.\nConditions: Keep the complete LRout and SRout working copies from those same runs in the process working directory.\nExample: Use LRout/LR_putative.SE.SH.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "short_depth",
          "label": "Short-read per-base depth",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply short-read per-base depth to the joint scoring step.\nValue: Sequence, position and short-read depth from the matching SR stage.\nIf omitted: The stage stops if the named file is absent.\nConditions: Keep the complete LRout and SRout working copies from those same runs in the process working directory.\nExample: Use SRout/SR_sort.depth.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "long_depth",
          "label": "Long-read per-base depth",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-D",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply long-read per-base depth to the joint scoring step.\nValue: Sequence, position and long-read depth from the matching LR stage.\nIf omitted: The stage stops if the named file is absent.\nConditions: Keep the complete LRout and SRout working copies from those same runs in the process working directory.\nExample: Use LRout/LR_sort.depth.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "long_rate",
          "label": "Long clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-R"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.75.\nConditions: The per-stage filters also use depth and the heterozygous fraction bounds.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "short_rate",
          "label": "Short clipping fraction for an error",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the fraction of clipped reads used to identify candidate errors from this evidence.\nValue: A ratio of supporting clipped reads to local depth; 0.8 means 80 percent.\nIf omitted: Use 0.75.\nConditions: The per-stage filters also use depth and the heterozygous fraction bounds.\nExample: Use 0.8 for the error-support fraction.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "lr_low",
          "label": "Lower heterozygous clipping bound for long reads",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-P"
          },
          "doc": "Purpose: Set the lower clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.4.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.3 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "lr_high",
          "label": "Upper heterozygous clipping bound for long reads",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-Q"
          },
          "doc": "Purpose: Set the upper clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.6.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.65 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "sr_low",
          "label": "Lower heterozygous clipping bound for short reads",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-p"
          },
          "doc": "Purpose: Set the lower clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.4.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.3 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "sr_high",
          "label": "Upper heterozygous clipping bound for short reads",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-q"
          },
          "doc": "Purpose: Set the upper clipped-to-depth ratio used by the heterozygous candidate filter.\nValue: A numeric fraction of the observed local read depth.\nIf omitted: Use 0.6.\nConditions: The bounds and high error-support cutoff influence separate filtering steps.\nExample: Use 0.65 for this boundary.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          }
        },
        {
          "id": "window",
          "label": "Regional reporting window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-w"
          },
          "doc": "Purpose: Group events by position into windows for out_regional.Report and its bedGraph.\nValue: Positive window and step size in bases.\nIf omitted: Use 1000000.\nConditions: The reporting program divides by this size. A small assembly may have a single window per contig; inspect the actual endpoint of the last window.\nExample: Use 1500 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "normalize",
          "label": "Error normalization window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-s"
          },
          "doc": "Purpose: Group nearby events for summary rates. Successive events from the same class in a bin receive decreasing weights.\nValue: Size in bases for the normalization bins, separate from the regional report windows.\nIf omitted: Use the integer part of 0.0001 times total assembly length.\nConditions: A supplied size goes directly into the division; select a positive value. The automatically computed size can be zero below 10000 total bases.\nExample: Use 250 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "gap_length",
          "label": "Minimum assembly gap length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-n"
          },
          "doc": "Purpose: Filter runs of N before gap events enter the error classification.\nValue: Run length in assembly bases.\nIf omitted: Use 10.\nConditions: Gap processing also treats sequence boundaries specially. Read the interval calls for the reported coordinate.\nExample: Use 11 bases to distinguish the two artificial gaps.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "gap_model",
          "label": "Gap classification model",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-j"
          },
          "doc": "Purpose: Choose which error class receives gap evidence during processing.\nValue: Use integer 1 for the regional model or 2 for the structural model.\nIf omitted: Use 1.\nConditions: The main program maps other integers back to 1. Downstream merging and evidence affect the events that actually survive.\nExample: Use 2 when assessing the structural-gap model.",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "skew",
          "label": "Local long-read depth asymmetry",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-f"
          },
          "doc": "Purpose: Set the permitted depth skew used when evaluating short-read calls against long-read depth in the joint assessment.\nValue: Numeric asymmetry threshold; 0.22 means a ratio threshold of 0.22.\nIf omitted: Use 0.1.\nConditions: The standalone joint stage rejects negative values.\nExample: Use 0.22 with both evidence sources.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "breaks",
          "label": "Write split assembly fragments",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-b"
          },
          "doc": "Purpose: Request an additional FASTA split at the structural breakpoints accepted by CRAQ.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: The joint and long-read routes can write out_correct.fa. The short-only main route does not pass this switch.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "regions",
          "label": "Search for extended error regions",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-u"
          },
          "doc": "Purpose: Use local evidence to locate a region around putative breakpoints.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: The evidence mode determines which class and coordinate convention the native code can report.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "plot",
          "label": "Draw a circular plot",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-y"
          },
          "doc": "Purpose: Render the position and regional score tracks into out_circos.pdf.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: The standalone script needs a readable ID list when plotting; the main command falls back to the size table.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "plot_ids",
          "label": "Scaffolds to draw",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict the circular figure to selected assembly IDs.\nValue: A text list with the exact scaffold name in column one; the assembly size table can serve as the list.\nIf omitted: Leave unused with plotting off; supply this path for a standalone plot.\nConditions: Used by the drawing step; it does not select rows for the main score table.\nExample: Use ids.tsv to draw tileA.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "min_report",
          "label": "Length cutoff for the genome summary",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-m"
          },
          "doc": "Purpose: Set the reference length cutoff used with N85 when choosing contigs to aggregate on the Genome line.\nValue: Reference cutoff in bases; the implementation has shorter-contig fallbacks.\nIf omitted: Use 1000000.\nConditions: The cutoff for the aggregate row does not remove all shorter per-contig output rows.\nExample: Use 5000 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "merge_window",
          "label": "Structural-event merge window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-M"
          },
          "doc": "Purpose: Set the distance used by the structural-event and gap merge step.\nValue: Distance in bases.\nIf omitted: Use 10000.\nConditions: Changes merged calls; consult the structural interval output.\nExample: Use 3000 bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          }
        },
        {
          "id": "empty_prefix",
          "label": "Legacy empty report prefix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-o"
          },
          "doc": "Purpose: Request the legacy switch whose branch clears the prefix for some output names.\nValue: A bare switch; this parser consumes no option value.\nIf omitted: Keep the out prefix.\nConditions: With this switch the final report is _final.Report. A following positional word is not adopted as its prefix and can end option parsing.\nExample: Enable -o after the other options to inspect _final.Report.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "small_indels",
          "label": "Write short indel evidence",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "T",
                "F"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-v"
          },
          "doc": "Purpose: Collect small insertion/deletion support and emit additional native evidence tables.\nValue: A literal T to enable or F to disable the named behavior.\nIf omitted: Use F.\nConditions: Inspect out_final_indel.err and out_final_indel.het under LRout in a standalone long-read stage, or under runAQI_out/locER_out in the final aggregation. Short-only mode can write the tables directly. Read the files to determine whether calls are present. Standalone AQI requires matching preparatory products.\nExample: Use T to request it explicitly.",
          "taffish:cli": {
            "origin": "local",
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
          "doc": "Status messages from the joint CRAQ stage. The score tables are written inside runAQI_out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "summaries",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Final and regional tabular reports",
          "doc": "Final and regional tabular reports under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/*_final.Report",
              "runAQI_out/out_regional.Report"
            ]
          }
        },
        {
          "id": "calls",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Error, heterozygosity and low-coverage intervals",
          "doc": "Error, heterozygosity and low-coverage intervals under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/locER_out/*.bed",
              "runAQI_out/strER_out/*.bed"
            ]
          }
        },
        {
          "id": "region_track",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Regional score track",
          "doc": "Regional score track under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/out_regional.AQI.bdg"
            ]
          }
        },
        {
          "id": "plot_file",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Requested circular plot",
          "doc": "Requested circular plot under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/out_circos.pdf"
            ]
          }
        },
        {
          "id": "split_fasta",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Requested breakpoint-split assembly",
          "doc": "Requested breakpoint-split assembly under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/out_correct.fa"
            ]
          }
        },
        {
          "id": "indels",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Short-indel evidence when produced",
          "doc": "Short-indel evidence when produced under the documented native working directory.",
          "outputBinding": {
            "glob": [
              "runAQI_out/locER_out/out_final_indel.*"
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
          "doc": "Status messages from the joint CRAQ stage. The score tables are written inside runAQI_out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The program opens additional files from writable LRout and SRout directories in its process working directory. Supply copies separately from the seven named arguments."
        ],
        "missingOutputs": [
          "The named report, interval, track, optional products and available evidence directories are collected at the documented depth. For a deeper or external main output path retrieve the native files at that location. Inspect stderr and unexpected partial products separately."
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
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "sizes"
              },
              {
                "input": "effective"
              },
              {
                "input": "short_calls"
              },
              {
                "input": "long_calls"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "lr_low"
              },
              {
                "input": "lr_high"
              },
              {
                "input": "sr_low"
              },
              {
                "input": "sr_high"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "min_report"
              },
              {
                "input": "merge_window"
              },
              {
                "input": "empty_prefix"
              },
              {
                "input": "small_indels"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "required-score-files",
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
                    "input": "sizes"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "effective"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_calls"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_calls"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_depth"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "long_depth"
                  }
                }
              ]
            },
            "doc": "Provide all seven release-specific files and prepare the auxiliary directories.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "window-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "window"
              },
              "value": 0
            },
            "doc": "Window arithmetic requires a positive regional step.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window"
              }
            }
          },
          {
            "key": "normalize-bound-gt",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "normalize"
              },
              "value": 0
            },
            "doc": "An explicitly supplied normalization step must be positive for the reporting program.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "normalize"
              }
            }
          },
          {
            "key": "skew-bound-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "skew"
              },
              "value": 0
            },
            "doc": "A negative skew is rejected.",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "skew"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "combine",
            "label": "Score the two evidence directories",
            "doc": "Supply both matching working directories and the seven files, then read runAQI_out/out_final.Report and out_regional.Report. Preserve the originals when repeating the operation.",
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
                "input": "sizes"
              },
              {
                "input": "effective"
              },
              {
                "input": "short_calls"
              },
              {
                "input": "long_calls"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "long_depth"
              },
              {
                "input": "long_rate"
              },
              {
                "input": "short_rate"
              },
              {
                "input": "lr_low"
              },
              {
                "input": "lr_high"
              },
              {
                "input": "sr_low"
              },
              {
                "input": "sr_high"
              },
              {
                "input": "window"
              },
              {
                "input": "normalize"
              },
              {
                "input": "gap_length"
              },
              {
                "input": "gap_model"
              },
              {
                "input": "skew"
              },
              {
                "input": "breaks"
              },
              {
                "input": "regions"
              },
              {
                "input": "plot"
              },
              {
                "input": "plot_ids"
              },
              {
                "input": "min_report"
              },
              {
                "input": "merge_window"
              },
              {
                "input": "empty_prefix"
              },
              {
                "input": "small_indels"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "sizes"
              },
              {
                "input": "effective"
              },
              {
                "input": "short_calls"
              },
              {
                "input": "long_calls"
              },
              {
                "input": "short_depth"
              },
              {
                "input": "long_depth"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply both matching working directories and the seven files, then read runAQI_out/out_final.Report and out_regional.Report. Preserve the originals when repeating the operation.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_eff.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_putative.RE.RH"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_putative.SE.SH"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_sort.depth"
                    }
                  }
                ]
              },
              {
                "key": "regional",
                "doc": "Use an explicit normalization and reporting window.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_eff.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_putative.RE.RH"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_putative.SE.SH"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  }
                ]
              },
              {
                "key": "plot",
                "doc": "Use the specified ID list and request a figure and split FASTA.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_eff.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_putative.RE.RH"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_putative.SE.SH"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "min_report"
                    },
                    "value": 5000
                  },
                  {
                    "ref": {
                      "input": "merge_window"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "gap_length"
                    },
                    "value": 11
                  },
                  {
                    "ref": {
                      "input": "gap_model"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "breaks"
                    },
                    "value": "T"
                  },
                  {
                    "ref": {
                      "input": "short_rate"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "long_rate"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "lr_low"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "sr_low"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "lr_high"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "sr_high"
                    },
                    "value": 0.65
                  },
                  {
                    "ref": {
                      "input": "skew"
                    },
                    "value": 0.22
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "T"
                  },
                  {
                    "ref": {
                      "input": "plot_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "ids.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": "F"
                  },
                  {
                    "ref": {
                      "input": "small_indels"
                    },
                    "value": "F"
                  }
                ]
              },
              {
                "key": "empty-prefix",
                "doc": "Use the legacy no-value switch and read _final.Report.",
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
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "assembly.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_eff.size"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_putative.RE.RH"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_putative.SE.SH"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "SRout/SR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "long_depth"
                    },
                    "value": {
                      "class": "File",
                      "location": "LRout/LR_sort.depth"
                    }
                  },
                  {
                    "ref": {
                      "input": "normalize"
                    },
                    "value": 250
                  },
                  {
                    "ref": {
                      "input": "window"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "empty_prefix"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-combine",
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
                        "input": "sizes"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "effective"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "short_calls"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "long_calls"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "short_depth"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "long_depth"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "metrics",
              "intervals",
              "optional-products"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/native-01/aq-default",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Status messages from the joint CRAQ stage. The score tables are written inside runAQI_out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr, the parameter echo and the files from the selected route. Some child stages fail without changing the main command's zero status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "metrics",
            "label": "Read the two score reports",
            "doc": "In runAQI_out/out_final.Report read the Genome or contig row. Covered.Rate and Low-confident.Rate are fractions. Avg.CRE and Avg.CSE are normalized event rates per million bases with R-AQI (100 times exp(-Avg.CRE/10)) and S-AQI (100 times exp(-Avg.CSE)) in parentheses. Per-contig rates use effective bases; the Genome row aggregates the selected contig spans. Read seq.size and LRout/LR_eff.size when long evidence is available, SRout/SR_eff.size for short-only runs. A higher score means fewer events under this model. In out_regional.Report inspect the contig, start, end and separate counts; window AQI is 100 times exp(-(CRE + 10*CSE)/10). A window with no counted calls scores 100; the terminal end can be contig length plus one. Read out_regional.AQI.bdg for the matching track.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "intervals",
            "label": "Locate calls and low-coverage intervals",
            "doc": "Under runAQI_out inspect locER_out/out_final.CRE.bed and .CRH.bed, plus strER_out/out_final.CSE.bed and .CSH.bed when long-read evidence is available. Read the reported locus ID as well as the displayed interval: some release coordinates are identical or extend past a contig end. The low-coverage file is strER_out/out_low_coverage.bed with long reads and locER_out/out_low_coverage.bed in short-only mode. A missing product and a present empty file convey different evidence.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "optional-products",
            "label": "Inspect requested follow-up products",
            "doc": "When plotting succeeds, read runAQI_out/out_circos.pdf. In routes with structural evidence, break=T requests runAQI_out/out_correct.fa; small-indel mode can emit locER_out/out_final_indel.err and .het. Check file contents and stderr as well as native exit status.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points.",
      "baseCommand": [
        "taf-craq"
      ],
      "inputs": [
        {
          "id": "show",
          "label": "Read the package help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points.",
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
          "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The package queries exit zero. The native help query exits one by design."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "show"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Read the package help",
            "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points. Read stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "show"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points. Read stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "show"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-show",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "show"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/host-01/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the tagged launcher help and CRAQ examples. The versioned package documents the native script entry points.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The package queries exit zero. The native help query exits one by design.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "label": "Identify the packaged release",
      "doc": "Print the TAFFISH package identity, version and repository.",
      "baseCommand": [
        "taf-craq"
      ],
      "inputs": [
        {
          "id": "show",
          "label": "Identify the packaged release",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the TAFFISH package identity, version and repository.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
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
          "doc": "Print the TAFFISH package identity, version and repository.",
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
          "doc": "Print the TAFFISH package identity, version and repository."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The package queries exit zero. The native help query exits one by design."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "show"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Identify the packaged release",
            "doc": "Print the TAFFISH package identity, version and repository. Read stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "show"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the TAFFISH package identity, version and repository. Read stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "show"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-show",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "show"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/host-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the TAFFISH package identity, version and repository.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The package queries exit zero. The native help query exits one by design.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native CRAQ help",
      "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10.",
      "baseCommand": [
        "taf-craq",
        "craq"
      ],
      "inputs": [
        {
          "id": "show",
          "label": "Read the native CRAQ help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10.",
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
          "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The package queries exit zero. The native help query exits one by design."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "show"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Read the native CRAQ help",
            "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10. Read stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "show"
              }
            ],
            "common": [
              {
                "input": "show"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10. Read stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "show"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-show",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "show"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/native-long-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the native usage including its retained 1.0.9-alpha banner. Upstream returns status 1 after writing this help to stdout. A CWL runner normally reports permanentFail for this query; the release file VERSION says 1.10.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The package queries exit zero. The native help query exits one by design.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
      "label": "Preview the generated CRAQ launch script",
      "doc": "Print the default CRAQ invocation or supply the CRAQ options to inspect. The fixed CRAQ command precedes all preview words. The package launcher stops after showing the generated script.",
      "baseCommand": [
        "taf-craq",
        "--compile",
        "craq"
      ],
      "inputs": [
        {
          "id": "words",
          "label": "CRAQ analysis arguments to preview",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Append the CRAQ analysis option words to the generated command.\nValue: An ordered list of individual option and value words. Files named in a preview need not be opened.\nIf omitted: Print the default script without added options.\nConditions: This form describes previews for CRAQ. Inspect the text on stdout.\nExample: Use -g, assembly.fa, -sms, long.bam as four successive items."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Generated shell on stdout.",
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
          "doc": "Generated shell on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No mapping or scoring products are produced."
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
          "date": "2026-11-30",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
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
                "input": "words"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "default",
            "label": "Preview the default script",
            "doc": "Print the tagged launcher script on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "words"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the tagged launcher script on stdout.",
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
                "key": "select-default",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "words"
                    }
                  }
                },
                "doc": "Leave the analysis arguments unset to preview the default script. Use the analysis preview task if you want to include arguments.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/host-01/compile",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "analysis",
            "label": "Preview a joint analysis command",
            "doc": "Inspect the complete script and the supplied CRAQ argument order on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "words"
              }
            ],
            "common": [
              {
                "input": "words"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the complete script and the supplied CRAQ argument order on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "words"
                    },
                    "value": [
                      "-g",
                      "assembly.fa",
                      "-sms",
                      "long.bam",
                      "-ngs",
                      "short.fq,mate.fq",
                      "-D",
                      "checked"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-analysis",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "words"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "words"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
                  "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
                  "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/host-01/compile-analysis",
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Generated shell on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No mapping or scoring products are produced.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "logs/bio/tools/craq/1.10-r1/rev-1/source/package/docs/help.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/bin/craq",
              "logs/bio/tools/craq/1.10-r1/rev-1/image-02/source/Doc/steprunREADME.md",
              "logs/bio/tools/craq/1.10-r1/rev-1/metrics-01/result.json"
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
