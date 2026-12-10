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
  "taffish:entryBasis": "The tagged barrnap 1.10.6-r1 release supplies Barrnap and the TAFFISH package launcher. This descriptor contains 4 processes. Each process records its parameter, usage and result coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/barrnap",
    "name": "barrnap",
    "version": "1.10.6-r1",
    "command": "taf-barrnap"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Annotate microbial RNA features",
      "doc": "Barrnap package 1.10.6-r1 contains the exact v1.10.6 script, whose native banner still says 1.10.5. The form uses explicit command mode: taf-barrnap barrnap, avoiding ambiguity between an input filename and a command. Default analysis searches rRNA only. --all enables rRNA, tRNA/tmRNA, ncRNA and mRNA/CDS-related features, not just RNA classes. It is not a complete genome annotation workflow. The selected kingdom chooses bundled models; ordinary analysis is offline. Input conversion uses any2fasta -k (bad input files may be skipped) and seqkit to remove gaps, uppercase and omit zero-length records. Repeated identical path strings are deduplicated, but sequence IDs/content are not deduplicated across different files. GFF coordinates refer to the normalized sequences, not necessarily the original gapped/FASTQ/GenBank input representation. Read actual GFF columns 1/3/4/5/7/9 and optional normalized FASTA alongside stderr. The Found N features total counts GFF rows, including overlapping feature classes; it is neither unique genes nor an independent biological acceptance metric. Every named output can replace an existing file; use an isolated writable working directory. File paths are transported by the fixed encoder; it cannot guarantee that all tool-internal shell paths work.",
      "baseCommand": [
        "taf-barrnap",
        "barrnap"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read Barrnap usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the native options for this exact release.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help"
          }
        },
        {
          "id": "version",
          "label": "Read native version banner",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Inspect the actual 1.10.5 banner of the 1.10.6 package.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          }
        },
        {
          "id": "citation",
          "label": "Read citation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--citation"
          },
          "doc": "Purpose: Read the upstream citation text.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --citation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--citation"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Suppress Barrnap progress and listdb messages; GFF stdout remains intact.\nValue: A no-value switch. True emits --quiet; false/null omit it.\nIf omitted: Print progress to stderr.\nConditions: Fatal errors reset quiet. It does not promise silence from all subprocesses.\nExample: Enable --quiet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          }
        },
        {
          "id": "debug",
          "label": "Keep diagnostic intermediates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--debug"
          },
          "doc": "Purpose: Run in the current directory and keep intermediate FASTA/index/tool tables instead of cleaning a private temporary directory.\nValue: A no-value switch. True emits --debug; false/null omit it.\nIf omitted: Use a temporary directory that is cleaned up.\nConditions: Use an isolated writable directory with simple path characters; fixed barrnap.* names can replace files, and internal unquoted paths are a limitation.\nExample: Enable --debug.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "listdb",
          "label": "List bundled or selected databases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--listdb"
          },
          "doc": "Purpose: List kingdoms and detected resource classes, then exit before input validation.\nValue: A no-value switch. True emits --listdb; false/null omit it.\nIf omitted: Do not request a database listing.\nConditions: No sequence input is needed. --quiet suppresses the listing. Listing is based on file names, not database integrity or scientific freshness.\nExample: Enable --listdb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--listdb"
          }
        },
        {
          "id": "updatedb",
          "label": "Rebuild a custom database",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--updatedb"
          },
          "doc": "Purpose: Run bigclean and install in the fixed /opt/conda/build workspace, then list databases. This downloads/rebuilds external resources.\nValue: A no-value switch. True emits --updatedb; false/null omit it.\nIf omitted: Use existing bundled/custom resources; normal prediction does not download.\nConditions: No sequence input. Needs network, build dependencies, space and write permission BOTH in /opt/conda/build and dbdir. A custom dbdir does not isolate build writes: clean/bigclean deletes matching model, taxonomy and mm.* intermediate caches there, then rebuilds them. install runs rm -f <dbdir>/<kingdom>/* for bac, arc and fun before copying/pressing models; keep unrelated files out of those folders. Do not run concurrent updates sharing the build workspace. Source/binding evidence only: offline tests never execute this mode. Do not target a trusted shared DB or the packaged DB.\nExample: Enable --updatedb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--updatedb"
          }
        },
        {
          "id": "dbdir",
          "label": "Database directory pathname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--dbdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a complete database tree for listing/prediction or the destination for an explicit update.\nValue: A backend-visible directory pathname. Prediction needs <kingdom>/<kingdom>.rRNA.cm and other selected models; ncRNA uses pressed indexes and mRNA needs the matching .dmnd. This string does not stage or mount the directory.\nIf omitted: Native path is /opt/conda/db in this fixed image.\nConditions: Keep the exact database tree and checksums. For prediction use an absolute path: analysis changes to a temporary directory before opening models. Listing runs before that directory change. Prefer the immutable bundled tree. Update may create the destination, deletes matching non-hidden files in bac/arc/fun with rm -f before installing, and also mutates the fixed /opt/conda/build workspace regardless of dbdir. It needs both locations writable and must not share that build workspace concurrently. Tool-internal commands interpolate paths without consistent quoting; use absolute simple paths without whitespace/shell metacharacters.\nExample: /opt/conda/db for the bundled tree; /work/barrnap-db for a separately authorized rebuild.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbdir"
          }
        },
        {
          "id": "kingdom",
          "label": "Kingdom model set",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bac",
                "arc",
                "fun"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 80,
            "prefix": "--kingdom"
          },
          "doc": "Purpose: Choose models and the default genetic-code selection.\nValue: bac = bacterial, arc = archaeal, fun = fungal. Case-sensitive machine values.\nIf omitted: Native choice is bac.\nConditions: Use the biological kingdom of the input, not a filename guess. This does not classify mixed organisms. All selected resources must exist in dbdir.\nExample: bac",
          "taffish:cli": {
            "origin": "local",
            "long": "--kingdom"
          }
        },
        {
          "id": "gcode",
          "label": "Genetic-code table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 90,
            "prefix": "--gcode",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the translation code passed to Aragorn and Pyrodigal when those branches run.\nValue: auto or a native genetic-code table string. The selected tool must support that code; this field does not enumerate a common supported set.\nIf omitted: Native auto: bac uses 11, arc 25, fun 1. String 0 also falls back through Perl false-value handling.\nConditions: Unused in rRNA-only/ncRNA-only modes. Barrnap does not validate the code against a table. In the tested tRNA-only case, not-a-code makes Aragorn report an unknown code; Barrnap then reads a missing output, reports zero features and exits 0. Read stderr and the actual GFF, rather than treating zero hits as a biological absence. Confirm code support in the dependency help.\nExample: 11",
          "taffish:cli": {
            "origin": "local",
            "long": "--gcode"
          }
        },
        {
          "id": "all",
          "label": "Enable all feature branches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 100,
            "prefix": "--all"
          },
          "doc": "Purpose: Enable rRNA, tRNA/tmRNA, ncRNA, mRNA/CDS/RBS/signal-peptide/terminator branches.\nValue: A no-value switch. True emits --all; false/null omit it.\nIf omitted: Only individually enabled branches run; rRNA is on by default.\nConditions: Overrides individual branch settings after the initial at-least-one-branch validation. --no-rrna --all alone fails that early validation; keep rRNA enabled or explicitly enable another branch. Operon detection code is inactive in this release.\nExample: Enable --all.",
          "taffish:cli": {
            "origin": "local",
            "long": "--all"
          }
        },
        {
          "id": "no_rrna",
          "label": "Disable default rRNA search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 110,
            "prefix": "--no-rrna"
          },
          "doc": "Purpose: Turn off the rRNA branch so an explicitly enabled alternative can run alone.\nValue: A no-value switch. True emits --no-rrna; false/null omit it.\nIf omitted: rRNA search is enabled.\nConditions: Enable trna, ncrna or mrna before analysis. all alone does not satisfy this early check. With all and another branch set, all subsequently re-enables rRNA.\nExample: Enable --no-rrna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-rrna"
          }
        },
        {
          "id": "trna",
          "label": "Add tRNA and tmRNA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 120,
            "prefix": "--trna"
          },
          "doc": "Purpose: Run Aragorn for transfer RNA and transfer-messenger RNA.\nValue: A no-value switch. True emits --trna; false/null omit it.\nIf omitted: Off unless --all is active.\nConditions: Uses gcode; the kingdom setting does not supply a separate tRNA covariance-model database.\nExample: Enable --trna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trna"
          }
        },
        {
          "id": "ncrna",
          "label": "Add noncoding RNA models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 130,
            "prefix": "--ncrna"
          },
          "doc": "Purpose: Run cmscan against the selected kingdom ncRNA model database.\nValue: A no-value switch. True emits --ncrna; false/null omit it.\nIf omitted: Off unless --all is active.\nConditions: Needs the pressed model and companions under dbdir.\nExample: Enable --ncrna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ncrna"
          }
        },
        {
          "id": "mrna",
          "label": "Add mRNA and CDS-related features",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 140,
            "prefix": "--mrna"
          },
          "doc": "Purpose: Run Pyrodigal, DIAMOND, TransTermHP and Ziggypep branches.\nValue: A no-value switch. True emits --mrna; false/null omit it.\nIf omitted: Off unless --all is active.\nConditions: The script skips this branch when the normalized FASTA file has fewer than 19000 bytes; this is a file-size test, not exactly a 19000-base threshold. Longer input may still fail Pyrodigal training. Result rows are not a validated gene-model hierarchy.\nExample: Enable --mrna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mrna"
          }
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
            "position": 150,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the thread request for Infernal, Pyrodigal, DIAMOND and database builds.\nValue: Positive integer CPU worker count; individual subprocesses may interpret scheduling differently.\nIf omitted: Native value is 1.\nConditions: Analysis requires >0. Database update branches before Barrnap checks; the form still documents a positive intended request.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads"
          }
        },
        {
          "id": "fast",
          "label": "Use HMM-only searches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 160,
            "prefix": "--fast"
          },
          "doc": "Purpose: Replace Infernal --rfam -g with --hmmonly.\nValue: A no-value switch. True emits --fast; false/null omit it.\nIf omitted: Use covariance-model searching with --rfam -g.\nConditions: Applies to rRNA/ncRNA searches, with a speed/sensitivity tradeoff; no accuracy equivalence is claimed.\nExample: Enable --fast.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fast"
          }
        },
        {
          "id": "evalue",
          "label": "Reporting E-value cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 170,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Set the E-value limit for Infernal and DIAMOND annotation.\nValue: A positive finite number; smaller values are more stringent. E-values depend on models/search space and are not a universal probability of correctness.\nIf omitted: Native value is 0.001.\nConditions: Analysis requires >0, even when only a branch that does not use it is selected. Read GFF score/source and the underlying selected resources.\nExample: 0.0001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue"
          }
        },
        {
          "id": "addids",
          "label": "Add feature identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 180,
            "prefix": "--addids"
          },
          "doc": "Purpose: Prepend ID=<Name-or-type>-<counter> to each row after sorting. Counters are per Name/type within this run; IDs are not stable between different analyses.\nValue: A no-value switch. True emits --addids; false/null omit it.\nIf omitted: Do not add this optional GFF content.\nConditions: No additional known condition.\nExample: Enable --addids.",
          "taffish:cli": {
            "origin": "local",
            "long": "--addids"
          }
        },
        {
          "id": "incseqreg",
          "label": "Include sequence-region lines",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 190,
            "prefix": "--incseqreg"
          },
          "doc": "Purpose: Add ##sequence-region lines with IDs and lengths from normalized input.\nValue: A no-value switch. True emits --incseqreg; false/null omit it.\nIf omitted: Do not add this optional GFF content.\nConditions: No additional known condition.\nExample: Enable --incseqreg.",
          "taffish:cli": {
            "origin": "local",
            "long": "--incseqreg"
          }
        },
        {
          "id": "incseq",
          "label": "Embed normalized sequences",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 200,
            "prefix": "--incseq"
          },
          "doc": "Purpose: Append ##FASTA and the normalized sequences to the GFF stream; it is not a byte-for-byte copy of original input.\nValue: A no-value switch. True emits --incseq; false/null omit it.\nIf omitted: Do not add this optional GFF content.\nConditions: No additional known condition.\nExample: Enable --incseq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--incseq"
          }
        },
        {
          "id": "outseq",
          "label": "Feature-sequence FASTA output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 210,
            "prefix": "--outseq",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract strand-aware sequences for every reported feature using bedtools.\nValue: Writable output filename; parent must exist. Empty string and the exact string 0 are Perl false values here and suppress export even though an option was supplied. Other names such as 00 or zero.fa request export. It is not limited to RNA rows when other branches run.\nIf omitted: No feature FASTA or barrnap.bed is written.\nConditions: A genuine export replaces the output and also writes/replaces barrnap.bed in the working directory. Empty string or 0 writes neither file; the form export task requires another filename but the native program does not reject those values. Overlapping rows give overlapping/duplicate sequences. The BED is zero-based half-open, while GFF is one-based inclusive. Failure can occur after GFF stdout has already been emitted. Do not reuse an input path or capture.stdout.\nExample: hits.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--outseq"
          }
        },
        {
          "id": "files",
          "label": "Input sequence files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1000,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply one or more sequence files to be normalized and annotated.\nValue: Ordered files accepted by any2fasta, including FASTA/GenBank/FASTQ and gzip forms. Use unique consistent sequence IDs. Repeated identical path strings are deduplicated.\nIf omitted: Analysis requires at least one named file or explicit stdin marker. Bare stdin without a marker is not consumed.\nConditions: Files must be readable and yield a nonempty normalized FASTA. any2fasta -k may skip malformed files; examine stderr and normalized IDs. The original input is not indexed or changed. Mixed files and stdin are available manually but not a selected basic form.\nExample: [small.fa, other.fa] containing distinct sequence IDs."
        },
        {
          "id": "stdin",
          "label": "Read a sequence stream",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1010,
            "prefix": "-"
          },
          "doc": "Purpose: Append the literal - marker; Barrnap maps it to /dev/stdin.\nValue: A no-value switch. True emits -; false/null omit it.\nIf omitted: No stdin marker is emitted.\nConditions: The caller supplies a finite sequence stream. This switch does not construct a pipe or a CWL stdin redirection.\nExample: Enable -."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Analysis writes GFF3 to stdout, including an empty header when no features are found. --incseqreg and --incseq add normalized sequence metadata/content. Help/version go to stdout; citation/listdb use stderr. The CWL capture is capture.stdout, not a native --output option.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Only consumed when an explicit - input marker is provided; selected file/query tasks leave stdin unused. The caller provides the finite sequence stream."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Analysis writes GFF3 to stdout, including an empty header when no features are found. --incseqreg and --incseq add normalized sequence metadata/content. Help/version go to stdout; citation/listdb use stderr. The CWL capture is capture.stdout, not a native --output option."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, feature counts, warnings, database listings and citation text use stderr. --quiet suppresses ordinary progress/listdb but not fatal errors. Child tools may still emit diagnostics. Inspect output content even with exit 0. Parse errors generally return 1, Barrnap validation/runtime errors 2, and child programs may differ."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Explicit --rrna and negating reset spellings for already-off switches (--no-all, --no-trna, --no-ncrna, --no-mrna, --no-fast, --no-quiet, --no-debug, --no-addids, --no-incseq, --no-incseqreg) remain manual CLI forms. Getopt abbreviations are not canonical fields. --legacy/--operon/--opdist/--lencutoff/--reject are commented out in this release and are not public options."
        ],
        "missingOutputs": [
          "CWL captures stdout only. Retrieve named output files/directories and stderr separately; result cards do not collect files."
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
          "evidence": "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md"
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
                "input": "citation"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              },
              {
                "input": "listdb"
              },
              {
                "input": "updatedb"
              },
              {
                "input": "dbdir"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "gcode"
              },
              {
                "input": "all"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "trna"
              },
              {
                "input": "ncrna"
              },
              {
                "input": "mrna"
              },
              {
                "input": "threads"
              },
              {
                "input": "fast"
              },
              {
                "input": "evalue"
              },
              {
                "input": "addids"
              },
              {
                "input": "incseqreg"
              },
              {
                "input": "incseq"
              },
              {
                "input": "outseq"
              },
              {
                "input": "files"
              },
              {
                "input": "stdin"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "sequence-input",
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
                        "input": "files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "files"
                      },
                      "min": 1
                    }
                  ]
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "stdin"
                  }
                }
              ]
            },
            "doc": "Native requirement: sequence input.",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                      "input": "version"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "citation"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "listdb"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "updatedb"
                    }
                  }
                ]
              }
            }
          },
          {
            "key": "positive-threads",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "Native requirement: positive threads.",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                          "input": "version"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "citation"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "listdb"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "updatedb"
                        }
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
            "key": "positive-evalue",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "evalue"
              },
              "value": 0
            },
            "doc": "Native requirement: positive evalue.",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                          "input": "version"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "citation"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "listdb"
                        }
                      },
                      {
                        "op": "emitted",
                        "ref": {
                          "input": "updatedb"
                        }
                      }
                    ]
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "evalue"
                  }
                }
              ]
            }
          },
          {
            "key": "enabled-branch-before-all",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "no_rrna"
                    }
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "trna"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "ncrna"
                  }
                },
                {
                  "op": "emitted",
                  "ref": {
                    "input": "mrna"
                  }
                }
              ]
            },
            "doc": "Native requirement: enabled branch before all.",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                      "input": "version"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "citation"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "listdb"
                    }
                  },
                  {
                    "op": "emitted",
                    "ref": {
                      "input": "updatedb"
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
            "label": "Read Barrnap usage",
            "doc": "Read the native options for this exact release. No data input or stdin. Result is on stdout.",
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
                "doc": "Read the native options for this exact release. No data input or stdin. Result is on stdout.",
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
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "version",
            "label": "Read native version banner",
            "doc": "Inspect the actual 1.10.5 banner of the 1.10.6 package. No data input or stdin. Result is on stdout.",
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
                "doc": "Inspect the actual 1.10.5 banner of the 1.10.6 package. No data input or stdin. Result is on stdout.",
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
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "citation",
            "label": "Read citation",
            "doc": "Read the upstream citation text. No data input or stdin. Result is on stderr.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "citation"
              }
            ],
            "common": [
              {
                "input": "citation"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the upstream citation text. No data input or stdin. Result is on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "citation"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-citation",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "citation"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "files",
            "label": "Annotate rRNA from files",
            "doc": "Prepare readable microbial sequence files with distinct IDs. Supply files; no stdin. Default bac rRNA output is GFF3 stdout. Optional parameters do not become required by appearing in this task.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "gcode"
              },
              {
                "input": "evalue"
              },
              {
                "input": "fast"
              },
              {
                "input": "addids"
              },
              {
                "input": "incseqreg"
              },
              {
                "input": "incseq"
              },
              {
                "input": "outseq"
              },
              {
                "input": "dbdir"
              }
            ],
            "common": [
              {
                "input": "files"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare readable microbial sequence files with distinct IDs. Supply files; no stdin. Default bac rRNA output is GFF3 stdout. Optional parameters do not become required by appearing in this task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "multiple",
                "doc": "Two files with distinct IDs; input order is retained during normalization.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      },
                      {
                        "class": "File",
                        "location": "other.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compressed",
                "doc": "The same FASTA in gzip form.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa.gz"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "tuned",
                "doc": "Use an explicit worker count, stricter E-value and HMM-only searching.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.0001
                  },
                  {
                    "ref": {
                      "input": "fast"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom-db",
                "doc": "Use the immutable bundled directory explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "dbdir"
                    },
                    "value": "/opt/conda/db"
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
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "citation"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "listdb"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "updatedb"
                            }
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
                            "input": "files"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "files"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "stdin"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "stream",
            "label": "Annotate rRNA from stdin",
            "doc": "Supply finite FASTA bytes externally and set stdin=true; do not set files. Output GFF3 goes to stdout. This declaration describes the stream prerequisite without generating a pipe.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "The caller supplies a finite sequence stream externally. This declaration does not create a pipe or CWL stdin binding."
            },
            "inputs": [
              {
                "input": "stdin"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "gcode"
              },
              {
                "input": "evalue"
              },
              {
                "input": "fast"
              },
              {
                "input": "addids"
              },
              {
                "input": "incseqreg"
              },
              {
                "input": "incseq"
              },
              {
                "input": "outseq"
              },
              {
                "input": "dbdir"
              }
            ],
            "common": [
              {
                "input": "stdin"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply finite FASTA bytes externally and set stdin=true; do not set files. Output GFF3 goes to stdout. This declaration describes the stream prerequisite without generating a pipe.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "prepared/small.fa, finite FASTA bytes supplied by the caller"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stdin"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream",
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
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "citation"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "listdb"
                            }
                          },
                          {
                            "op": "emitted",
                            "ref": {
                              "input": "updatedb"
                            }
                          }
                        ]
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "stdin"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "files"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "arc",
            "label": "Annotate archaeal rRNA",
            "doc": "Prepare a sequence file from this kingdom, supply files and explicitly select kingdom=arc. No stdin; GFF3 goes to stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "kingdom"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a sequence file from this kingdom, supply files and explicitly select kingdom=arc. No stdin; GFF3 goes to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "arc.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "kingdom"
                    },
                    "value": "arc"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-arc",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "kingdom"
                      },
                      "value": "arc"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "fun",
            "label": "Annotate fungal rRNA",
            "doc": "Prepare a sequence file from this kingdom, supply files and explicitly select kingdom=fun. No stdin; GFF3 goes to stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "kingdom"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a sequence file from this kingdom, supply files and explicitly select kingdom=fun. No stdin; GFF3 goes to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "fun.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "kingdom"
                    },
                    "value": "fun"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fun",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "kingdom"
                      },
                      "value": "fun"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "all",
            "label": "Annotate all supported feature branches",
            "doc": "Supply files and enable all. Keep the default rRNA setting. Requires bundled/custom resources for every branch. No stdin. GFF3 may contain RNA, CDS, RBS, signal-peptide and terminator rows; count actual rows by type.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "all"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "gcode"
              },
              {
                "input": "evalue"
              },
              {
                "input": "fast"
              },
              {
                "input": "addids"
              },
              {
                "input": "incseqreg"
              },
              {
                "input": "incseq"
              },
              {
                "input": "outseq"
              },
              {
                "input": "dbdir"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "all"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply files and enable all. Keep the default rRNA setting. Requires bundled/custom resources for every branch. No stdin. GFF3 may contain RNA, CDS, RBS, signal-peptide and terminator rows; count actual rows by type.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "all"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "export",
                "doc": "Write feature FASTA and BED alongside GFF with IDs and normalized sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "all"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outseq"
                    },
                    "value": "hits.fa"
                  },
                  {
                    "ref": {
                      "input": "addids"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "incseqreg"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "incseq"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "all"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "feature_fasta",
              "bed"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "trna",
            "label": "Annotate only tRNA/tmRNA",
            "doc": "Supply files, enable trna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "trna"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "gcode"
              },
              {
                "input": "outseq"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "trna"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply files, enable trna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_rrna"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "trna"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "code",
                "doc": "Use an explicitly selected bacterial translation table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_rrna"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "trna"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gcode"
                    },
                    "value": "11"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trna",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "no_rrna"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "trna"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ncrna"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mrna"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "feature_fasta",
              "bed"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "ncrna",
            "label": "Annotate only ncRNA",
            "doc": "Supply files, enable ncrna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "ncrna"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "gcode"
              },
              {
                "input": "outseq"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "ncrna"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply files, enable ncrna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_rrna"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ncrna"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ncrna",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "no_rrna"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "ncrna"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "trna"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mrna"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "feature_fasta",
              "bed"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "mrna",
            "label": "Annotate only mRNA/CDS-related features",
            "doc": "Supply files, enable mrna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "mrna"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "gcode"
              },
              {
                "input": "outseq"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "no_rrna"
              },
              {
                "input": "mrna"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply files, enable mrna and no_rrna=true; leave all and the other optional branches off. No stdin. Read the branch-specific GFF rows; this does not infer a complete annotation or biological accuracy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_rrna"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mrna"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mrna",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "no_rrna"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "mrna"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "all"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "trna"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ncrna"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "feature_fasta",
              "bed"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "export",
            "label": "Export feature sequences",
            "doc": "Supply files and a new nonempty outseq filename other than the exact string 0, with an existing writable parent. Native empty-string/0 values suppress export; this task requires actual export. No stdin. Capture GFF stdout and retrieve both the named feature FASTA and barrnap.bed.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "outseq"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              },
              {
                "input": "kingdom"
              },
              {
                "input": "gcode"
              },
              {
                "input": "evalue"
              },
              {
                "input": "fast"
              },
              {
                "input": "addids"
              },
              {
                "input": "incseqreg"
              },
              {
                "input": "incseq"
              },
              {
                "input": "dbdir"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "outseq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply files and a new nonempty outseq filename other than the exact string 0, with an existing writable parent. Native empty-string/0 values suppress export; this task requires actual export. No stdin. Capture GFF stdout and retrieve both the named feature FASTA and barrnap.bed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outseq"
                    },
                    "value": "hits.fa"
                  }
                ]
              },
              {
                "key": "full-gff",
                "doc": "Also add IDs, sequence-region lines and normalized FASTA to the GFF stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "small.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "outseq"
                    },
                    "value": "hits.fa"
                  },
                  {
                    "ref": {
                      "input": "addids"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "incseqreg"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "incseq"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-export",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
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
                            "input": "outseq"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outseq"
                          },
                          "value": ""
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "outseq"
                          },
                          "value": "0"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "feature_fasta",
              "bed"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "debug",
            "label": "Retain intermediate files for inspection",
            "doc": "Prepare a new empty writable scratch directory with a simple path, supply files and set debug=true. No stdin. Read GFF stdout and retained barrnap.* intermediates; do not share the directory with another run.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "debug"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a new empty writable scratch directory with a simple path, supply files and set debug=true. No stdin. Read GFF stdout and retained barrnap.* intermediates; do not share the directory with another run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "nohits.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-debug",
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
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "citation"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "listdb"
                                }
                              },
                              {
                                "op": "emitted",
                                "ref": {
                                  "input": "updatedb"
                                }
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
                                "input": "files"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "files"
                              },
                              "min": 1
                            }
                          ]
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "stdin"
                            }
                          }
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "debug"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "debug_files"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "listdb",
            "label": "Inspect installed database names",
            "doc": "No sequence input or stdin. Enable listdb; read stderr, not stdout. This checks detected resource names, not content integrity.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "listdb"
              },
              {
                "input": "dbdir"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "listdb"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "No sequence input or stdin. Enable listdb; read stderr, not stdout. This checks detected resource names, not content integrity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "listdb"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "selected",
                "doc": "Inspect the selected bundled directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "listdb"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dbdir"
                    },
                    "value": "/opt/conda/db"
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Demonstrate quiet suppression: no listing is printed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "listdb"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-listdb",
                "severity": "error",
                "assert": {
                  "op": "emitted",
                  "ref": {
                    "input": "listdb"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "updatedb",
            "label": "Rebuild a separately managed database",
            "doc": "Only for an explicitly authorized network-enabled maintenance run: provide sufficient space and write permission in BOTH the fixed /opt/conda/build workspace and a new isolated absolute dbdir, then enable updatedb. Do not run another update sharing /opt/conda/build. No sequence input or stdin. Custom dbdir does not isolate build cleanup: matching caches in the shared build directory are removed/rebuilt, and matching non-hidden files in target bac/arc/fun subdirectories are deleted before install. Source/binding checked only; offline tests never execute this example. Record resource versions/checksums before reuse.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "updatedb"
              },
              {
                "input": "dbdir"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "updatedb"
              },
              {
                "input": "dbdir"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Only for an explicitly authorized network-enabled maintenance run: provide sufficient space and write permission in BOTH the fixed /opt/conda/build workspace and a new isolated absolute dbdir, then enable updatedb. Do not run another update sharing /opt/conda/build. No sequence input or stdin. Custom dbdir does not isolate build cleanup: matching caches in the shared build directory are removed/rebuilt, and matching non-hidden files in target bac/arc/fun subdirectories are deleted before install. Source/binding checked only; offline tests never execute this example. Record resource versions/checksums before reuse.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "updatedb"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dbdir"
                    },
                    "value": "/work/barrnap-db"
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
                "key": "select-updatedb",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "updatedb"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dbdir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "database",
              "database_build"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Analysis writes GFF3 to stdout, including an empty header when no features are found. --incseqreg and --incseq add normalized sequence metadata/content. Help/version go to stdout; citation/listdb use stderr. The CWL capture is capture.stdout, not a native --output option.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, feature counts, warnings, database listings and citation text use stderr. --quiet suppresses ordinary progress/listdb but not fatal errors. Child tools may still emit diagnostics. Inspect output content even with exit 0. Parse errors generally return 1, Barrnap validation/runtime errors 2, and child programs may differ.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "feature_fasta",
            "label": "Optional feature FASTA",
            "doc": "A nonempty outseq other than the exact string 0 selects this file. It contains strand-aware sequences for all reported rows, including non-RNA/overlapping classes. Validate FASTA count and lengths against actual GFF and normalized input. Existing output is replaced. Empty string and 0 suppress export.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outseq"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outseq"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outseq"
                  },
                  "value": "0"
                }
              ]
            }
          },
          {
            "key": "bed",
            "label": "Extraction BED sidecar",
            "doc": "A nonempty outseq other than 0 also writes/replaces barrnap.bed in the working directory. Empty string and 0 suppress both files. Rows use zero-based half-open intervals corresponding to GFF features; this is an extraction intermediate, not an additional annotation result.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "outseq"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outseq"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "outseq"
                  },
                  "value": "0"
                }
              ]
            }
          },
          {
            "key": "debug_files",
            "label": "Preserved debug intermediates",
            "doc": "debug uses the current directory and leaves barrnap.fasta, .fai, tool tables/logs and branch-specific files. Fixed names may replace old files; use isolated scratch space. Without debug, private intermediate files are cleaned.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "debug"
              }
            }
          },
          {
            "key": "database",
            "label": "Custom database tree",
            "doc": "updatedb creates/uses dbdir/bac, dbdir/arc and dbdir/fun. install first runs rm -f <kingdom-directory>/*, removing matching non-hidden files, then copies models and runs cmpress. This is replacement, not a safe merge of a shared directory. Resource contents depend on external services; record checksums before reuse. Source evidence only; no network update was run.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "updatedb"
              }
            }
          },
          {
            "key": "database_build",
            "label": "Shared database build workspace",
            "doc": "updatedb always runs make -C /opt/conda/build, even with a custom dbdir. clean/bigclean removes matching covariance-model/index files, ncRNA lists, taxonomy/lineage intermediates, protein/model intermediates, the recursive mm.* workspace, Rfam and downloaded CSV lists. It then downloads/rebuilds intermediates there. The Makefile does not clear every cached source (for example Sprot and taxdump.tar.gz can remain). Requires write permission and enough space in this fixed workspace; concurrent updates can interfere. No update was executed in the offline evidence.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "updatedb"
              }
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
      "id": "#launcher",
      "class": "CommandLineTool",
      "label": "Read TAFFISH package help",
      "doc": "Read the fixed wrapper help without starting the container. For native usage select main/help, whose explicit command is taf-barrnap barrnap --help. Option-leading defaults can also be reached with the wrapper -- separator; do not assume a filename-leading command-mode call means Barrnap. For package identity use #package-version. For the generated shell script use #package-compile.",
      "baseCommand": [
        "taf-barrnap"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read package help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Read the fixed package identity, wrapper routing and examples.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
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
          "doc": "Tagged docs/help.md text on stdout.",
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
          "doc": "Tagged docs/help.md text on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper/launcher diagnostics only; no sequence analysis."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL captures stdout only. Retrieve named output files/directories and stderr separately; result cards do not collect files."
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
          "evidence": "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md"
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
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read package help",
            "doc": "Read the fixed package identity, wrapper routing and examples. No sequence input or stdin; result goes to stdout.",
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
                "doc": "Read the fixed package identity, wrapper routing and examples. No sequence input or stdin; result goes to stdout.",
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
                  "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
                  "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Tagged docs/help.md text on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper/launcher diagnostics only; no sequence analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/README.md",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/bin/barrnap",
              "https://github.com/tseemann/barrnap/blob/041901a01d9b4408444a2447e331979b1a633420/test/test.sh"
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
      "doc": "Invoke taf-barrnap --version with an empty CWL job. Read the TAFFISH package identity for 1.10.6-r1 in capture.stdout. No input files or stdin are needed.",
      "baseCommand": [
        "taf-barrnap",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package identity for 1.10.6-r1 in capture.stdout.",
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
          "doc": "Read the TAFFISH package identity for 1.10.6-r1 in capture.stdout."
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
          "evidence": "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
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
            "doc": "Invoke taf-barrnap --version with an empty CWL job. Read the TAFFISH package identity for 1.10.6-r1 in capture.stdout. No input files or stdin are needed.",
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
                "doc": "Submit {} and read the TAFFISH package identity for 1.10.6-r1 in capture.stdout.",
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
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package identity for 1.10.6-r1 in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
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
      "doc": "Invoke taf-barrnap --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
      "baseCommand": [
        "taf-barrnap",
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
          "evidence": "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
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
            "doc": "Invoke taf-barrnap --compile with an empty CWL job. Read the generated shell script for the default invocation in capture.stdout. No input files or stdin are needed. On the command line, append ordinary App arguments after --compile to inspect that invocation. The generated script is printed without execution.",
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
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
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
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper errors remain in stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/docs/help.md",
              "https://github.com/taffish/barrnap/blob/b14ba1efc29b724c497dd8e59e8fcfad90ef21e5/target/taf-barrnap-v1.10.6-r1"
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
