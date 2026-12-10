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
  "taffish:entryBasis": "The fixed release installs six owner-provided Python commands. The native help, resolved argument parser and source were checked for each. All six have their own forms. The navigation and packaging-version queries address the tagged host wrapper. Search engines and gene predictors are dependencies and are not separate processes in this document. Production database transfers and distributed service operation are outside the execution evidence.",
  "taffish:app": {
    "repository": "https://github.com/taffish/eggnog-mapper",
    "name": "eggnog-mapper",
    "version": "2.1.15-r1",
    "command": "taf-eggnog-mapper"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an eggNOG-mapper task",
      "doc": "Read wrapper help. Choose the main mapper for functional annotation, standalone HMM mapping for a hit table, database preparation for resources, or the server/worker forms for a local service. The default upstream command is emapper.py.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Prints the tagged TAFFISH help, including the release's database prerequisites.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The verified wrapper query left stderr empty.",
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
          "role": "mixed",
          "doc": "Prints the tagged TAFFISH help, including the release's database prerequisites."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The verified wrapper query left stderr empty."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#emapper",
            "#download-data",
            "#create-database",
            "#hmm-mapper",
            "#hmm-server",
            "#hmm-worker"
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
            "label": "Choose an eggNOG-mapper task",
            "doc": "Read wrapper help. Choose the main mapper for functional annotation, standalone HMM mapping for a hit table, database preparation for resources, or the server/worker forms for a local service. The default upstream command is emapper.py.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No dataset or input stream is needed."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read wrapper help. Choose the main mapper for functional annotation, standalone HMM mapping for a hit table, database preparation for resources, or the server/worker forms for a local service. The default upstream command is emapper.py.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints the tagged TAFFISH help, including the release's database prerequisites.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The verified wrapper query left stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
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
      "label": "Read the TAFFISH packaging version",
      "doc": "Read the exact package identity and revision from the host wrapper without opening a database.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Prints package eggnog-mapper, version 2.1.15-r1, kind and repository.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The verified wrapper query left stderr empty.",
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
          "role": "mixed",
          "doc": "Prints package eggnog-mapper, version 2.1.15-r1, kind and repository."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The verified wrapper query left stderr empty."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the TAFFISH packaging version",
            "doc": "Read the exact package identity and revision from the host wrapper without opening a database.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No dataset or input stream is needed."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the exact package identity and revision from the host wrapper without opening a database.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Prints package eggnog-mapper, version 2.1.15-r1, kind and repository.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The verified wrapper query left stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#emapper",
      "class": "CommandLineTool",
      "label": "Assign orthology and functional annotation",
      "doc": "Choose protein or coding-sequence search, contig gene prediction, annotation from existing seeds, prior-result caching or novel-family lookup. The v2 mapper expects eggNOG DB 5.0.2. Ordinary annotation requires separately provided matching database files. The data_dir option points to the directory containing them.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "emapper.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "version",
          "label": "Native program version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the running program's own version and exit.\nValue: A switch with no following argument.\nIf omitted: Continue to the selected task.\nConditions: No sequence input is needed. This query is separate from the wrapper version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          },
          "taffish:nativeDefault": {
            "doc": "Continue to the selected task."
          }
        },
        {
          "id": "list_taxa",
          "label": "List available annotation scopes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--list_taxa"
          },
          "doc": "Purpose: List the taxonomy used to interpret annotation scope names and IDs.\nValue: A switch with no following argument.\nIf omitted: Continue to the selected task.\nConditions: Read stdout by its tab-separated header. This release printed 376 data rows.\nExample: Enable --list_taxa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--list_taxa"
          },
          "taffish:nativeDefault": {
            "doc": "Continue to the selected task."
          }
        },
        {
          "id": "cpu",
          "label": "Available CPU cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Set the number of logical CPUs available to this command.\nValue: An integer count. Zero asks the program to use the available CPU count.\nIf omitted: The released program uses 1.\nConditions: For a server pool the total must be at least the server count times workers per server, and divisible by that product.\nExample: --cpu 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "mp_start_method",
          "label": "Worker process startup",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fork",
                "spawn",
                "forkserver"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--mp_start_method"
          },
          "doc": "Purpose: Choose how Python starts child processes.\nValue: spawn starts a fresh interpreter, fork inherits the parent's process state, and forkserver asks a separate process to fork children.\nIf omitted: The released program uses spawn.\nConditions: Availability depends on the operating system. The fixed Linux image uses Python multiprocessing.\nExample: --mp_start_method spawn",
          "taffish:cli": {
            "origin": "local",
            "long": "--mp_start_method"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses spawn."
          }
        },
        {
          "id": "resume",
          "label": "Resume existing results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--resume"
          },
          "doc": "Purpose: Keep recognized outputs and resume processing from previously written results.\nValue: A switch with no following argument.\nIf omitted: A fresh run normally stops at conflicting outputs.\nConditions: Supply the same project prefix, directory, compatible inputs and settings as the earlier run.\nExample: Enable --resume.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
          },
          "taffish:nativeDefault": {
            "doc": "A fresh run normally stops at conflicting outputs."
          }
        },
        {
          "id": "override",
          "label": "Replace existing results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--override"
          },
          "doc": "Purpose: Allow the program to replace earlier outputs for this project.\nValue: A switch with no following argument.\nIf omitted: Existing outputs normally cause a conflict unless the run is resumed.\nConditions: Use a destination where these project files may be replaced.\nExample: Enable --override.",
          "taffish:cli": {
            "origin": "local",
            "long": "--override"
          },
          "taffish:nativeDefault": {
            "doc": "Existing outputs normally cause a conflict unless the run is resumed."
          }
        },
        {
          "id": "input",
          "label": "Query file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the records to search, annotate, translate or match against the cache.\nValue: A readable FASTA of proteins, coding sequences or contigs according to the selected input type.\nIf omitted: Sequence searches require the file. Existing-seed annotation can run without it unless the task requests sequence-derived results.\nConditions: Keep stable record identifiers. GFF IDs, seed queries and cached annotations must match when the selected task uses those resources.\nExample: -i protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          },
          "taffish:nativeDefault": {
            "doc": "Sequence searches require the file. Existing-seed annotation can run without it unless the task requests sequence-derived results."
          }
        },
        {
          "id": "itype",
          "label": "Biological input type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "CDS",
                "proteins",
                "genome",
                "metagenome"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--itype"
          },
          "doc": "Purpose: Tell the mapper how to interpret the records in the input file.\nValue: proteins uses amino acids, CDS uses coding DNA, genome uses genomic contigs and metagenome uses mixed metagenomic contigs.\nIf omitted: The released program uses proteins.\nConditions: For genome and metagenome, gene prediction is controlled separately. CDS may use nucleotide search or explicit translation.\nExample: --itype proteins",
          "taffish:cli": {
            "origin": "local",
            "long": "--itype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses proteins."
          }
        },
        {
          "id": "translate",
          "label": "Translate coding sequences",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--translate"
          },
          "doc": "Purpose: Translate coding DNA to protein before the applicable search or while writing predicted sequences.\nValue: A switch with no following argument.\nIf omitted: Use the native workflow for the selected input type and search engine.\nConditions: With CDS, this changes the search or decoding route. For blastx gene prediction it affects the predicted FASTA. HMMER mode automatically requests translation for CDS.\nExample: Enable --translate.",
          "taffish:cli": {
            "origin": "local",
            "long": "--translate"
          },
          "taffish:nativeDefault": {
            "doc": "Use the native workflow for the selected input type and search engine."
          }
        },
        {
          "id": "annotate_hits_table",
          "label": "Existing seed-ortholog table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--annotate_hits_table",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Start annotation from seed assignments already calculated for each query.\nValue: Tab-separated input with at least query ID, seed target ID, E-value and bit score in that order. A release .emapper.seed_orthologs file is suitable.\nIf omitted: The existing-seed task needs a table. Search tasks ordinarily create one.\nConditions: Select no_search explicitly. With query and a search mode the table can be ignored. IDs must be recognizable by the supplied eggNOG database.\nExample: --annotate_hits_table seeds.tsv",
          "taffish:cli": {
            "origin": "local",
            "long": "--annotate_hits_table"
          },
          "taffish:nativeDefault": {
            "doc": "The existing-seed task needs a table. Search tasks ordinarily create one."
          }
        },
        {
          "id": "cache_file",
          "label": "Previous annotation with sequence checksums",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--cache",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Reuse prior functional annotations when the query can be matched in the cache.\nValue: A readable eggNOG-mapper annotation table previously written with --md5.\nIf omitted: Cache mode reports that an annotation cache is required.\nConditions: Select cache and supply the query FASTA. Unmatched sequences go into .emapper.no_annotations.fasta.\nExample: --cache prior.annotations",
          "taffish:cli": {
            "origin": "local",
            "long": "--cache",
            "short": "-c"
          },
          "taffish:nativeDefault": {
            "doc": "Cache mode reports that an annotation cache is required."
          }
        },
        {
          "id": "data_dir",
          "label": "eggNOG data directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--data_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Locate the annotation, taxonomy and selected search resources.\nValue: An existing readable directory with the files expected by this v2 release, including eggnog.db and taxonomy files when the task annotates.\nIf omitted: Use EGGNOG_DATA_DIR when set, otherwise the program's installation data directory. Production databases are supplied separately.\nConditions: The explicit directory takes precedence over EGGNOG_DATA_DIR and the program's installation data directory.\nExample: --data_dir eggnog-data",
          "taffish:cli": {
            "origin": "local",
            "long": "--data_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use EGGNOG_DATA_DIR when set, otherwise the program's installation data directory. Production databases are supplied separately."
          }
        },
        {
          "id": "genepred",
          "label": "Gene prediction on contigs",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "search",
                "prodigal"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--genepred"
          },
          "doc": "Purpose: Choose how to find coding regions before functional annotation.\nValue: search uses translated similarity hits from DIAMOND or MMseqs. prodigal runs the packaged gene predictor first.\nIf omitted: The released program uses search.\nConditions: Used with genome or metagenome inputs. HMMER cannot infer genes through the search method.\nExample: --genepred search",
          "taffish:cli": {
            "origin": "local",
            "long": "--genepred"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses search."
          }
        },
        {
          "id": "trans_table",
          "label": "Genetic code",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--trans_table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the genetic code used when translating coding DNA.\nValue: Pass an NCBI translation-table identifier as one text argument, such as 11 for the bacterial, archaeal and plastid code.\nIf omitted: Each underlying translator uses its own default genetic code.\nConditions: Used by the selected search engine, gene predictor or sequence translator. It has no role for an already translated protein.\nExample: --trans_table 11",
          "taffish:cli": {
            "origin": "local",
            "long": "--trans_table"
          },
          "taffish:nativeDefault": {
            "doc": "Each underlying translator uses its own default genetic code."
          }
        },
        {
          "id": "training_genome",
          "label": "Genome used to train Prodigal",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--training_genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Train the gene caller before predicting genes in the query input.\nValue: A separate genomic FASTA suitable for Prodigal training.\nIf omitted: No training genome is read. An existing training file can still be supplied.\nConditions: Choose prodigal and provide the training_file path for the generated model. Train on a suitable genome of sufficient length.\nExample: --training_genome training-genome.fa",
          "taffish:cli": {
            "origin": "local",
            "long": "--training_genome"
          },
          "taffish:nativeDefault": {
            "doc": "No training genome is read. An existing training file can still be supplied."
          }
        },
        {
          "id": "training_file",
          "label": "Prodigal training file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--training_file",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate previously trained parameters or name the training file to generate.\nValue: One filesystem path. Without training_genome it must already exist. With training_genome it names the training output.\nIf omitted: Use the predictor's normal training behavior unless an explicit training genome was requested.\nConditions: Used by the prodigal gene-prediction route. Its parent must be writable when training and readable when reusing a file.\nExample: --training_file prodigal.trn",
          "taffish:cli": {
            "origin": "local",
            "long": "--training_file"
          },
          "taffish:nativeDefault": {
            "doc": "Use the predictor's normal training behavior unless an explicit training genome was requested."
          }
        },
        {
          "id": "allow_overlaps",
          "label": "Overlapping translated-search predictions",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "strand",
                "diff_frame",
                "all"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--allow_overlaps"
          },
          "doc": "Purpose: Decide which overlapping blastx-derived coding hits may survive.\nValue: none rejects overlap beyond tolerance, strand permits opposite strands, diff_frame permits different frames, and all permits overlap.\nIf omitted: The released program uses none.\nConditions: Only applies to gene prediction inferred from translated alignment hits.\nExample: --allow_overlaps none",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow_overlaps"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses none."
          }
        },
        {
          "id": "overlap_tol",
          "label": "Allowed overlap fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--overlap_tol"
          },
          "doc": "Purpose: Set how much of the hit length may overlap before a translated-search prediction is treated as overlapping.\nValue: A fraction from 0 to 1. Zero flags any positive overlap.\nIf omitted: The released program uses 0.0.\nConditions: Applies to search-based prediction on contigs together with allow_overlaps.\nExample: --overlap_tol 0.1",
          "taffish:cli": {
            "origin": "local",
            "long": "--overlap_tol"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 0.0."
          }
        },
        {
          "id": "mode",
          "label": "Analysis route",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "diamond",
                "mmseqs",
                "hmmer",
                "no_search",
                "cache",
                "novel_fams"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-m"
          },
          "doc": "Purpose: Choose how the program obtains the seed or annotation used for each query.\nValue: diamond and mmseqs use sequence alignment, hmmer uses profile-based search, no_search reads a seed table, cache reuses checksum-bearing annotations, and novel_fams uses its separate family databases.\nIf omitted: The released program uses diamond.\nConditions: Match the resources to the selected route. The named existing-seed task explicitly selects no_search to bypass a check of the default DIAMOND database.\nExample: -m diamond",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses diamond."
          }
        },
        {
          "id": "pident",
          "label": "Minimum sequence identity",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--pident"
          },
          "doc": "Purpose: Filter search alignments by the fraction of identical aligned residues.\nValue: Percentage on a 0–100 scale.\nIf omitted: No user-specified percent-identity threshold is added.\nConditions: Used by DIAMOND or MMseqs with identity fields available. Short-form DIAMOND output lacks these fields.\nExample: --pident 80.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--pident"
          },
          "taffish:nativeDefault": {
            "doc": "No user-specified percent-identity threshold is added."
          }
        },
        {
          "id": "query_cover",
          "label": "Minimum query coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--query_cover"
          },
          "doc": "Purpose: Filter alignments by how much of the query they cover.\nValue: Percentage on a 0–100 scale for DIAMOND or MMseqs.\nIf omitted: No explicit query-coverage minimum is supplied.\nConditions: Use the full alignment output. Standalone HMM mapping has a separate 0–1 coverage option.\nExample: --query_cover 70.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--query_cover"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit query-coverage minimum is supplied."
          }
        },
        {
          "id": "subject_cover",
          "label": "Minimum target coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--subject_cover"
          },
          "doc": "Purpose: Filter alignments by coverage of the matching target sequence.\nValue: Percentage on a 0–100 scale.\nIf omitted: No explicit target-coverage minimum is supplied.\nConditions: DIAMOND and MMseqs need coverage-bearing results. This filter does not apply to HMMER.\nExample: --subject_cover 70.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--subject_cover"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit target-coverage minimum is supplied."
          }
        },
        {
          "id": "evalue",
          "label": "Maximum search E-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--evalue"
          },
          "doc": "Purpose: Retain search matches at or below this expectation value.\nValue: A nonnegative floating-point expectation value.\nIf omitted: The released program uses 0.001.\nConditions: This is the search-stage threshold. The seed annotation cutoff is separate.\nExample: --evalue 0.001",
          "taffish:cli": {
            "origin": "local",
            "long": "--evalue"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 0.001."
          }
        },
        {
          "id": "score",
          "label": "Minimum search score",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--score"
          },
          "doc": "Purpose: Exclude hits scoring below this alignment threshold.\nValue: A numeric bit-score threshold.\nIf omitted: No explicit search-score cutoff is supplied.\nConditions: Engine support differs. The main HMM parser does not forward this field under the HMM search object's score name.\nExample: --score 40.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--score"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit search-score cutoff is supplied."
          }
        },
        {
          "id": "dmnd_algo",
          "label": "DIAMOND indexing algorithm",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--dmnd_algo",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the DIAMOND search algorithm used to index the query or reference.\nValue: auto allows automatic selection, 0 requests double indexing, 1 query indexing and ctg the contiguous-seed algorithm.\nIf omitted: The released program uses auto.\nConditions: Only used in DIAMOND-backed searches.\nExample: --dmnd_algo ctg",
          "taffish:cli": {
            "origin": "local",
            "long": "--dmnd_algo"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses auto."
          }
        },
        {
          "id": "dmnd_db",
          "label": "DIAMOND search database",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--dmnd_db",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace the default protein search database with a prepared DIAMOND database.\nValue: One readable DIAMOND .dmnd file.\nIf omitted: Look for the mode's default DIAMOND database beneath the data directory.\nConditions: When performing functional annotation, hit IDs must correspond to the selected annotation resources.\nExample: --dmnd_db housekeeping.dmnd",
          "taffish:cli": {
            "origin": "local",
            "long": "--dmnd_db"
          },
          "taffish:nativeDefault": {
            "doc": "Look for the mode's default DIAMOND database beneath the data directory."
          }
        },
        {
          "id": "sensmode",
          "label": "DIAMOND sensitivity",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "default",
                "fast",
                "mid-sensitive",
                "sensitive",
                "more-sensitive",
                "very-sensitive",
                "ultra-sensitive"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--sensmode"
          },
          "doc": "Purpose: Choose the search effort used to find homologous sequences.\nValue: fast and mid-sensitive reduce search effort, sensitive is the mapper default, more-sensitive, very-sensitive and ultra-sensitive request increasing effort, and default uses DIAMOND's own default.\nIf omitted: The released program uses sensitive.\nConditions: Used by DIAMOND-backed modes. Iterative search stops at the selected sensitivity.\nExample: --sensmode sensitive",
          "taffish:cli": {
            "origin": "local",
            "long": "--sensmode"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses sensitive."
          }
        },
        {
          "id": "dmnd_iterate",
          "label": "Iterative DIAMOND search",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "yes",
                "no"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--dmnd_iterate"
          },
          "doc": "Purpose: Control whether DIAMOND proceeds through earlier sensitivity levels before the final level.\nValue: The literal text yes enables iteration and no disables it. The option takes a value.\nIf omitted: The released program uses yes.\nConditions: Used with DIAMOND. Available in the pinned DIAMOND 2.1.3.\nExample: --dmnd_iterate no",
          "taffish:cli": {
            "origin": "local",
            "long": "--dmnd_iterate"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses yes."
          }
        },
        {
          "id": "matrix",
          "label": "DIAMOND scoring matrix",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "BLOSUM62",
                "BLOSUM90",
                "BLOSUM80",
                "BLOSUM50",
                "BLOSUM45",
                "PAM250",
                "PAM70",
                "PAM30"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--matrix"
          },
          "doc": "Purpose: Choose the amino-acid substitution matrix used when scoring alignments.\nValue: BLOSUM45, BLOSUM50, BLOSUM62, BLOSUM80 and BLOSUM90 are BLOSUM matrices. PAM30, PAM70 and PAM250 select PAM matrices at the named distances.\nIf omitted: Use the DIAMOND backend's matrix.\nConditions: Gap-opening and extension costs must be compatible with the chosen matrix.\nExample: --matrix BLOSUM62",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrix"
          },
          "taffish:nativeDefault": {
            "doc": "Use the DIAMOND backend's matrix."
          }
        },
        {
          "id": "dmnd_frameshift",
          "label": "DIAMOND frameshift penalty",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--dmnd_frameshift"
          },
          "doc": "Purpose: Set the penalty for frameshifts during a translated DNA search.\nValue: An integer score penalty.\nIf omitted: No explicit frameshift option is passed to DIAMOND.\nConditions: For the released CDS test input a penalty of 15 succeeded with --dmnd_iterate no. The default iterative search on that input failed while joining DIAMOND output blocks.\nExample: --dmnd_frameshift 15",
          "taffish:cli": {
            "origin": "local",
            "long": "--dmnd_frameshift"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit frameshift option is passed to DIAMOND."
          }
        },
        {
          "id": "gapopen",
          "label": "Gap-opening penalty",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--gapopen"
          },
          "doc": "Purpose: Change the score penalty for starting an alignment gap.\nValue: An integer penalty in substitution-score units.\nIf omitted: Use the DIAMOND penalty for its selected matrix.\nConditions: Use a gap-opening and extension pair supported by the selected DIAMOND matrix.\nExample: --gapopen 11",
          "taffish:cli": {
            "origin": "local",
            "long": "--gapopen"
          },
          "taffish:nativeDefault": {
            "doc": "Use the DIAMOND penalty for its selected matrix."
          }
        },
        {
          "id": "gapextend",
          "label": "Gap-extension penalty",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--gapextend"
          },
          "doc": "Purpose: Change the score penalty for extending an alignment gap.\nValue: An integer penalty per extension.\nIf omitted: Use the DIAMOND extension penalty.\nConditions: Use a supported pair of penalties for the selected DIAMOND matrix.\nExample: --gapextend 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--gapextend"
          },
          "taffish:nativeDefault": {
            "doc": "Use the DIAMOND extension penalty."
          }
        },
        {
          "id": "dmnd_block_size",
          "label": "DIAMOND block size",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--block_size"
          },
          "doc": "Purpose: Set the number of sequence letters processed in a block, affecting memory and temporary storage.\nValue: A positive numeric size in billions of sequence letters.\nIf omitted: Leave block size to DIAMOND.\nConditions: Provided to the packaged DIAMOND backend.\nExample: --block_size 0.5",
          "taffish:cli": {
            "origin": "local",
            "long": "--block_size"
          },
          "taffish:nativeDefault": {
            "doc": "Leave block size to DIAMOND."
          }
        },
        {
          "id": "dmnd_index_chunks",
          "label": "DIAMOND index chunks",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--index_chunks"
          },
          "doc": "Purpose: Divide the seed index into this many chunks to trade memory for work.\nValue: A positive integer chunk count.\nIf omitted: Leave the index chunk count to DIAMOND.\nConditions: Only relevant to DIAMOND-backed search.\nExample: --index_chunks 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--index_chunks"
          },
          "taffish:nativeDefault": {
            "doc": "Leave the index chunk count to DIAMOND."
          }
        },
        {
          "id": "outfmt_short",
          "label": "Four-column DIAMOND hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--outfmt_short"
          },
          "doc": "Purpose: Reduce the raw DIAMOND hit table to query, subject, E-value and score.\nValue: A switch with no following argument.\nIf omitted: Request the ordinary alignment columns.\nConditions: The shortened table lacks coordinates, identity and coverage. The translated search used to infer genes retains the longer format.\nExample: Enable --outfmt_short.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfmt_short"
          },
          "taffish:nativeDefault": {
            "doc": "Request the ordinary alignment columns."
          }
        },
        {
          "id": "dmnd_ignore_warnings",
          "label": "Continue past DIAMOND warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--dmnd_ignore_warnings"
          },
          "doc": "Purpose: Pass the backend setting that allows it to continue through its sequence-content warnings.\nValue: A switch with no following argument.\nIf omitted: Use DIAMOND's warning behavior.\nConditions: Confirm the supplied biological input type before using this option.\nExample: Enable --dmnd_ignore_warnings.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dmnd_ignore_warnings"
          },
          "taffish:nativeDefault": {
            "doc": "Use DIAMOND's warning behavior."
          }
        },
        {
          "id": "mmseqs_db",
          "label": "MMseqs database prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--mmseqs_db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate a prepared MMseqs sequence database together with its index and companion files.\nValue: One path to the database prefix inside an accessible, pre-staged directory. Keep the database files sharing that prefix together.\nIf omitted: Use mmseqs/mmseqs.db within the selected data directory.\nConditions: A CWL File containing just one component is insufficient. The ordinary example can instead supply a data directory with the standard layout.\nExample: --mmseqs_db eggnog-data/mmseqs/mmseqs.db",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmseqs_db"
          },
          "taffish:nativeDefault": {
            "doc": "Use mmseqs/mmseqs.db within the selected data directory."
          }
        },
        {
          "id": "start_sens",
          "label": "Initial MMseqs sensitivity",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--start_sens"
          },
          "doc": "Purpose: Set the sensitivity at the start of the MMseqs search schedule.\nValue: A numeric MMseqs sensitivity score.\nIf omitted: The released program uses 3.\nConditions: Used with MMseqs, in conjunction with the number of steps and the final sensitivity.\nExample: --start_sens 3.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--start_sens"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 3."
          }
        },
        {
          "id": "sens_steps",
          "label": "MMseqs sensitivity steps",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--sens_steps"
          },
          "doc": "Purpose: Set the number of stages used to increase MMseqs search sensitivity.\nValue: A positive integer count of stages.\nIf omitted: The released program uses 3.\nConditions: Only relevant in MMseqs mode.\nExample: --sens_steps 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--sens_steps"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 3."
          }
        },
        {
          "id": "final_sens",
          "label": "Final MMseqs sensitivity",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--final_sens"
          },
          "doc": "Purpose: Set the last sensitivity level attempted by MMseqs.\nValue: A numeric MMseqs sensitivity score.\nIf omitted: The released program uses 7.\nConditions: Interpret with start_sens and sens_steps.\nExample: --final_sens 7.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--final_sens"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 7."
          }
        },
        {
          "id": "mmseqs_sub_mat",
          "label": "MMseqs substitution matrix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--mmseqs_sub_mat",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the matrix MMseqs uses to score sequence substitutions.\nValue: One matrix specification accepted by the installed MMseqs backend.\nIf omitted: Leave the matrix selection to MMseqs.\nConditions: Use a matrix available to that backend.\nExample: --mmseqs_sub_mat aa:blosum62.out,nucl:nucleotide.out",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmseqs_sub_mat"
          },
          "taffish:nativeDefault": {
            "doc": "Leave the matrix selection to MMseqs."
          }
        },
        {
          "id": "db",
          "label": "HMM search target",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--database",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the HMM or sequence resource to search, or the named database of an existing HMM service.\nValue: One argument. A named eggNOG HMM database such as bact, a local database path, or a client database:host:port specification selects the target.\nIf omitted: HMM searching requires an explicit target.\nConditions: Keep pressed .h3 files, any ID map and the database in the same accessible layout. The main mapper needs a supported eggNOG target for the seed step.\nExample: --database bact",
          "taffish:cli": {
            "origin": "local",
            "long": "--database",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "HMM searching requires an explicit target."
          }
        },
        {
          "id": "servers_list",
          "label": "HMM server address list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 44,
            "prefix": "--servers_list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the endpoints of already running HMM servers instead of selecting a single endpoint.\nValue: An existing text file with one host:port address per line.\nIf omitted: Use the selected database and any endpoint encoded in the database argument.\nConditions: Use the client-visible ID map for the same database and retain the database selection. Server reachability is a runtime prerequisite.\nExample: --servers_list servers.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--servers_list"
          },
          "taffish:nativeDefault": {
            "doc": "Use the selected database and any endpoint encoded in the database argument."
          }
        },
        {
          "id": "qtype",
          "label": "HMM query data type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hmm",
                "seq"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--qtype"
          },
          "doc": "Purpose: Tell the HMM search whether the input records are sequences or profile models.\nValue: seq reads sequences. hmm reads an HMM file as queries.\nIf omitted: The released program uses seq.\nConditions: Choose a compatible target: a profile query is normally searched against a sequence target.\nExample: --qtype seq",
          "taffish:cli": {
            "origin": "local",
            "long": "--qtype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses seq."
          }
        },
        {
          "id": "dbtype",
          "label": "HMM target data type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hmmdb",
                "seqdb"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--dbtype"
          },
          "doc": "Purpose: Tell the HMM program how its target database is stored.\nValue: hmmdb selects a profile database. seqdb selects a sequence database.\nIf omitted: The released program uses hmmdb.\nConditions: In-memory sequence targets require the release's .seqdb and .map companions. Pressed HMMs need their companion index files.\nExample: --dbtype hmmdb",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbtype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses hmmdb."
          }
        },
        {
          "id": "usemem",
          "label": "In-memory HMM service",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--usemem"
          },
          "doc": "Purpose: Load the HMM search database into memory using a local master and workers for this run.\nValue: A switch with no following argument.\nIf omitted: Use the disk-backed search route for a local database.\nConditions: Requires an appropriate database, available memory and local port pairs. Annotation database memory loading is controlled by dbmem.\nExample: Enable --usemem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--usemem"
          },
          "taffish:nativeDefault": {
            "doc": "Use the disk-backed search route for a local database."
          }
        },
        {
          "id": "port",
          "label": "First HMM client port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the starting client port for the local HMM server pool.\nValue: An available TCP port number. The next adjacent port is used by a worker.\nIf omitted: The released program uses 51700.\nConditions: Keep the client and worker ports available. The remote or disk-only route uses different connection rules.\nExample: --port 51840",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 51700."
          }
        },
        {
          "id": "end_port",
          "label": "End of HMM port range",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "--end_port"
          },
          "doc": "Purpose: Bound the search for available local HMM server port pairs.\nValue: An upper port bound, greater than the first port. The implementation tries client ports below the bound in steps of two.\nIf omitted: The released program uses 53200.\nConditions: Allow space for client/worker pairs and any retry.\nExample: --end_port 51848",
          "taffish:cli": {
            "origin": "local",
            "long": "--end_port"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 53200."
          }
        },
        {
          "id": "num_servers",
          "label": "Number of HMM servers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "--num_servers"
          },
          "doc": "Purpose: Start this many local HMM masters.\nValue: A positive integer count.\nIf omitted: The released program uses 1.\nConditions: Reserve a client/worker port pair per master. The CPU budget must accommodate and divide evenly among the workers.\nExample: --num_servers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_servers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "num_workers",
          "label": "Workers per HMM server",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--num_workers"
          },
          "doc": "Purpose: Start this many workers for each local HMM master.\nValue: A positive integer count per master.\nIf omitted: The released program uses 1.\nConditions: The total worker count is num_servers multiplied by num_workers.\nExample: --num_workers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_workers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "timeout_load_server",
          "label": "Server-load attempts",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--timeout_load_server"
          },
          "doc": "Purpose: Limit readiness attempts on a port during HMM server startup.\nValue: An integer attempt count. The implementation waits progressively longer between checks.\nIf omitted: The released program uses 10.\nConditions: Elapsed wall time also depends on database loading and retries on other ports.\nExample: --timeout_load_server 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--timeout_load_server"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 10."
          }
        },
        {
          "id": "maxhits",
          "label": "HMM hits per query",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--hmm_maxhits"
          },
          "doc": "Purpose: Limit the number of HMM hits reported for each query.\nValue: An integer hit count. Zero requests all hits.\nIf omitted: The released program uses 1.\nConditions: Used by HMM search.\nExample: --hmm_maxhits 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_maxhits"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "report_no_hits",
          "label": "Include queries without HMM matches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--report_no_hits"
          },
          "doc": "Purpose: Keep records for queries with no reported HMM matches in the HMM hit report.\nValue: A switch with no following argument.\nIf omitted: Omit no-hit entries from the HMM hit report.\nConditions: Relevant to HMM output and distinct from cache misses.\nExample: Enable --report_no_hits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_no_hits"
          },
          "taffish:nativeDefault": {
            "doc": "Omit no-hit entries from the HMM hit report."
          }
        },
        {
          "id": "maxseqlen",
          "label": "HMM query length ceiling",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--hmm_maxseqlen"
          },
          "doc": "Purpose: Skip query sequences exceeding the selected length during HMM mapping.\nValue: An integer maximum sequence length in residues for a protein input.\nIf omitted: The released program uses 5000.\nConditions: Queries exceeding this limit may be absent from the results.\nExample: --hmm_maxseqlen 5000",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_maxseqlen"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 5000."
          }
        },
        {
          "id": "Z",
          "label": "Assumed search database size",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--Z"
          },
          "doc": "Purpose: Set the effective database size that HMMER uses for E-value estimates.\nValue: Positive numeric sequence count.\nIf omitted: The released program uses 40000000.\nConditions: Use a consistent effective size when comparing E-values across runs.\nExample: --Z 40000000.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--Z"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 40000000."
          }
        },
        {
          "id": "cut_ga",
          "label": "Model gathering thresholds",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 57,
            "prefix": "--cut_ga"
          },
          "doc": "Purpose: Apply curated gathering thresholds encoded by the HMM models.\nValue: A switch with no following argument.\nIf omitted: Use the applicable ordinary reporting thresholds.\nConditions: The selected models must supply GA thresholds.\nExample: Enable --cut_ga.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_ga"
          },
          "taffish:nativeDefault": {
            "doc": "Use the applicable ordinary reporting thresholds."
          }
        },
        {
          "id": "clean_overlaps",
          "label": "HMM overlap filtering",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 58,
            "prefix": "--clean_overlaps",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Resolve reported overlapping domain hits by their E-values.\nValue: none disables cleaning. all and clans apply to scanning a profile database, and hmmsearch_all and hmmsearch_clans apply when the profiles are queries. Clan-aware modes use Pfam clan relationships.\nIf omitted: No explicit overlap cleanup is requested.\nConditions: Match the method to query/target orientation. Clan filtering applies to Pfam data.\nExample: --clean_overlaps none",
          "taffish:cli": {
            "origin": "local",
            "long": "--clean_overlaps"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit overlap cleanup is requested."
          }
        },
        {
          "id": "no_annot",
          "label": "Search without functional transfer",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 59,
            "prefix": "--no_annot"
          },
          "doc": "Purpose: Stop after the search and seed stages and omit the functional annotation table.\nValue: A switch with no following argument.\nIf omitted: Attempt functional annotation with the selected resources.\nConditions: Use a search mode. Cache mode rejects this switch. Requesting ortholog reporting still requires the annotation database.\nExample: Enable --no_annot.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_annot"
          },
          "taffish:nativeDefault": {
            "doc": "Attempt functional annotation with the selected resources."
          }
        },
        {
          "id": "dbmem",
          "label": "Load the annotation database into memory",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 60,
            "prefix": "--dbmem"
          },
          "doc": "Purpose: Keep the eggnog.db annotation data in memory during this run.\nValue: A switch with no following argument.\nIf omitted: Read the annotation database from its file.\nConditions: The full reference can be large. The memory requirement scales with the actual database.\nExample: Enable --dbmem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbmem"
          },
          "taffish:nativeDefault": {
            "doc": "Read the annotation database from its file."
          }
        },
        {
          "id": "seed_ortholog_evalue",
          "label": "Maximum seed E-value for annotation",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 61,
            "prefix": "--seed_ortholog_evalue"
          },
          "doc": "Purpose: Reject a seed assignment whose E-value is worse than the transfer threshold.\nValue: A nonnegative expectation value. Smaller values are more stringent.\nIf omitted: The released program uses 0.001.\nConditions: This controls annotation transfer, independently of the upstream search threshold.\nExample: --seed_ortholog_evalue 0.001",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed_ortholog_evalue"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 0.001."
          }
        },
        {
          "id": "seed_ortholog_score",
          "label": "Minimum seed bit score for annotation",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 62,
            "prefix": "--seed_ortholog_score"
          },
          "doc": "Purpose: Prevent functional transfer from seed hits whose bit score is too low.\nValue: A numeric minimum bit score.\nIf omitted: Apply no user-specified minimum seed bit score.\nConditions: Use the seed table's bit-score column.\nExample: --seed_ortholog_score 80.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--seed_ortholog_score"
          },
          "taffish:nativeDefault": {
            "doc": "Apply no user-specified minimum seed bit score."
          }
        },
        {
          "id": "tax_scope",
          "label": "Taxonomic scope for transfer",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 63,
            "prefix": "--tax_scope",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict the seed clades eligible to supply an annotation.\nValue: One argument: a supplied scope name such as auto or bacteria, an ordered comma-separated list of taxon IDs/names, a readable scope file path, or none to disable scope filtering.\nIf omitted: The released program uses auto.\nConditions: Run list_taxa to see the taxon names/IDs. A custom file must be visible at the path supplied.\nExample: --tax_scope bacteria",
          "taffish:cli": {
            "origin": "local",
            "long": "--tax_scope"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses auto."
          }
        },
        {
          "id": "tax_scope_mode",
          "label": "Choose an eligible clade",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--tax_scope_mode",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select which seed clade supplies annotations once scope filtering has been applied.\nValue: broadest or narrowest uses the outermost or innermost seed clade, inner_broadest and inner_narrowest use the scope intersection, and a second scope list selects the narrowest intersection with that list.\nIf omitted: The released program uses inner_narrowest.\nConditions: Its effect depends on tax_scope and the seed's clades.\nExample: --tax_scope_mode inner_broadest",
          "taffish:cli": {
            "origin": "local",
            "long": "--tax_scope_mode"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses inner_narrowest."
          }
        },
        {
          "id": "target_orthologs",
          "label": "Allowed ortholog relationships",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "one2one",
                "many2one",
                "one2many",
                "many2many",
                "all"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--target_orthologs"
          },
          "doc": "Purpose: Limit functional transfer by the relationship of orthologs to the seed.\nValue: one2one, many2one, one2many and many2many select their respective cardinalities. all accepts all supported classes.\nIf omitted: The released program uses all.\nConditions: A more restrictive relationship can reduce available transferred annotations.\nExample: --target_orthologs one2one",
          "taffish:cli": {
            "origin": "local",
            "long": "--target_orthologs"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses all."
          }
        },
        {
          "id": "target_taxa",
          "label": "Include taxa for transfer",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "--target_taxa",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit the orthologs used for annotation transfer to the selected taxa and their descendants.\nValue: Comma-separated taxonomy IDs in one argument.\nIf omitted: All taxa are eligible before other filters.\nConditions: Each selected ID must resolve in the supplied taxonomy database. In the ortholog report an asterisk marks a member selected for annotation.\nExample: --target_taxa 1000565,76114,62928",
          "taffish:cli": {
            "origin": "local",
            "long": "--target_taxa"
          },
          "taffish:nativeDefault": {
            "doc": "All taxa are eligible before other filters."
          }
        },
        {
          "id": "excluded_taxa",
          "label": "Exclude taxa from transfer",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "--excluded_taxa",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove orthologs belonging to selected taxa or their descendants from transfer.\nValue: Comma-separated taxonomy IDs in one argument.\nIf omitted: No taxa are explicitly excluded.\nConditions: Use IDs present in the supplied taxonomy database. An excluded species can still appear in the ortholog report with its member unmarked.\nExample: --excluded_taxa 62928",
          "taffish:cli": {
            "origin": "local",
            "long": "--excluded_taxa"
          },
          "taffish:nativeDefault": {
            "doc": "No taxa are explicitly excluded."
          }
        },
        {
          "id": "report_orthologs",
          "label": "Write the ortholog report",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 68,
            "prefix": "--report_orthologs"
          },
          "doc": "Purpose: Write candidate ortholog relationships and mark the members selected for annotation.\nValue: A switch with no following argument.\nIf omitted: Omit the separate .emapper.orthologs report.\nConditions: Requires the annotation and taxonomy resources. Read orth_type for the seed and the asterisk on individual member names for selection.\nExample: Enable --report_orthologs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_orthologs"
          },
          "taffish:nativeDefault": {
            "doc": "Omit the separate .emapper.orthologs report."
          }
        },
        {
          "id": "go_evidence",
          "label": "GO evidence policy",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "experimental",
                "non-electronic",
                "all"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 69,
            "prefix": "--go_evidence"
          },
          "doc": "Purpose: Choose which evidence codes can supply Gene Ontology terms.\nValue: experimental uses the release's experimental code set, non-electronic excludes ND and IEA, and all retains all codes.\nIf omitted: The released program uses non-electronic.\nConditions: This filters GO terms only; other annotation columns have their own sources.\nExample: --go_evidence experimental",
          "taffish:cli": {
            "origin": "local",
            "long": "--go_evidence"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses non-electronic."
          }
        },
        {
          "id": "pfam_realign",
          "label": "Pfam domain alignment",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "none",
                "realign",
                "denovo"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 70,
            "prefix": "--pfam_realign"
          },
          "doc": "Purpose: Choose whether to transfer Pfam assignments or compute an additional profile alignment.\nValue: none keeps ordinary transfer, realign checks the transferred domains, and denovo searches the available Pfam database.\nIf omitted: The released program uses none.\nConditions: Both alignment modes need a query FASTA and prepared matching Pfam resources. Inspect .emapper.pfam for detailed hits.\nExample: --pfam_realign realign",
          "taffish:cli": {
            "origin": "local",
            "long": "--pfam_realign"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses none."
          }
        },
        {
          "id": "md5",
          "label": "Include the query checksum",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 71,
            "prefix": "--md5"
          },
          "doc": "Purpose: Add the sequence MD5 to annotation rows so completed annotations can be reused as a cache.\nValue: A switch with no following argument.\nIf omitted: Write ordinary annotation rows without a sequence checksum.\nConditions: In no_search supply the corresponding query FASTA. When combined with excel in the tested release, the TSV header repeats md5 but the row has one checksum.\nExample: Enable --md5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--md5"
          },
          "taffish:nativeDefault": {
            "doc": "Write ordinary annotation rows without a sequence checksum."
          }
        },
        {
          "id": "output",
          "label": "Project output prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 72,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Give output files a common project name.\nValue: A text basename used before .emapper.* in the output directory.\nIf omitted: Sequence-search modes and standalone HMM searches require a prefix. Give an explicit prefix for the other described analysis tasks.\nConditions: Use a distinct prefix per job. Reusing a populated prefix may require resume or override.\nExample: --output example",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "taffish:nativeDefault": {
            "doc": "Sequence-search modes and standalone HMM searches require a prefix. Give an explicit prefix for the other described analysis tasks."
          }
        },
        {
          "id": "output_dir",
          "label": "Final output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 73,
            "prefix": "--output_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory that receives the project's result files.\nValue: An existing writable directory path in the execution environment.\nIf omitted: Use the directory in which the program starts.\nConditions: The parser requires a directory that already exists. The runner collects only the documented work-directory patterns.\nExample: --output_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use the directory in which the program starts."
          }
        },
        {
          "id": "scratch_dir",
          "label": "Scratch directory for results",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 74,
            "prefix": "--scratch_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write intermediate results on scratch storage and move completed products to the final directory.\nValue: An existing writable scratch directory path.\nIf omitted: Build results in the final output directory.\nConditions: Use a scratch location distinct from the final destination. Preserve sufficient storage and inspect files if a run stops early.\nExample: --scratch_dir scratch",
          "taffish:cli": {
            "origin": "local",
            "long": "--scratch_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Build results in the final output directory."
          }
        },
        {
          "id": "temp_dir",
          "label": "Directory for temporary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 75,
            "prefix": "--temp_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place backend temporary files in the selected directory.\nValue: An existing writable path in the execution environment.\nIf omitted: Use the process's starting directory.\nConditions: Provide enough temporary space for the chosen database and search.\nExample: --temp_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use the process's starting directory."
          }
        },
        {
          "id": "no_file_comments",
          "label": "Suppress optional file comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 76,
            "prefix": "--no_file_comments"
          },
          "doc": "Purpose: Remove optional invocation and statistics lines from the output reports.\nValue: A switch with no following argument.\nIf omitted: Include the usual run information and statistics.\nConditions: The tested annotation TSV still contains the #query column header.\nExample: Enable --no_file_comments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_file_comments"
          },
          "taffish:nativeDefault": {
            "doc": "Include the usual run information and statistics."
          }
        },
        {
          "id": "decorate_gff",
          "label": "GFF feature annotation",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 77,
            "prefix": "--decorate_gff",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Attach search and annotation fields to matching GFF features.\nValue: Use no to disable, yes for the GFF from gene prediction, or a path to an existing accessible GFF file.\nIf omitted: The released program uses no.\nConditions: Existing GFF feature IDs must match query IDs. Cache mode does not implement GFF decoration.\nExample: --decorate_gff yes",
          "taffish:cli": {
            "origin": "local",
            "long": "--decorate_gff"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses no."
          }
        },
        {
          "id": "decorate_gff_ID_field",
          "label": "GFF identifier attribute",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 78,
            "prefix": "--decorate_gff_ID_field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the GFF attribute whose value is used to match a feature to an annotated query.\nValue: One case-sensitive GFF attribute name.\nIf omitted: The released program uses ID.\nConditions: Used when decorating a GFF. Its value, not the contig name alone, must match the query identifier.\nExample: --decorate_gff_ID_field ID",
          "taffish:cli": {
            "origin": "local",
            "long": "--decorate_gff_ID_field"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses ID."
          }
        },
        {
          "id": "excel",
          "label": "Write the annotation workbook",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 79,
            "prefix": "--excel"
          },
          "doc": "Purpose: Also export a spreadsheet of functional annotation rows.\nValue: A switch with no following argument.\nIf omitted: Write the ordinary annotation table without the additional .xlsx workbook.\nConditions: With md5, compare actual TSV row width with the header. The tested XLSX has one checksum column.\nExample: Enable --excel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--excel"
          },
          "taffish:nativeDefault": {
            "doc": "Write the ordinary annotation table without the additional .xlsx workbook."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Informational messages, database errors and timing can appear on stdout. Quantitative annotations are in the named result files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "files_annotations",
          "label": "Functional annotation table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the #query header and non-comment TSV rows for seed, E-value, score, clade, COG category and inferred terms. A valid run can have zero data rows. With MD5 and Excel together the tested text header repeats md5 while each row has one checksum.",
          "outputBinding": {
            "glob": [
              "*.emapper.annotations",
              "*/*.emapper.annotations"
            ]
          }
        },
        {
          "id": "files_hits",
          "label": "Raw search matches",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read this engine-specific tab-separated table for raw alignment or model matches. DIAMOND short output has four columns. Direct CDS blastx query coordinates are nucleotides; pretranslated CDS query coordinates are amino acids. A failed HMM run can leave this file alone.",
          "outputBinding": {
            "glob": [
              "*.emapper.hits",
              "*/*.emapper.hits"
            ]
          }
        },
        {
          "id": "files_seeds",
          "label": "Selected seed orthologs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read query, chosen target, E-value and score. The ordinary DIAMOND/MMseqs table can also include coordinates, identity and percent coverage. HMM profile matches and the refined seed can have different IDs and scores.",
          "outputBinding": {
            "glob": [
              "*.emapper.seed_orthologs",
              "*/*.emapper.seed_orthologs"
            ]
          }
        },
        {
          "id": "files_orthologs",
          "label": "Reported orthologs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the relationship type to identify the seed. The report also lists candidate members outside the selected taxa. An asterisk before an individual ortholog ID marks a member selected for functional annotation.",
          "outputBinding": {
            "glob": [
              "*.emapper.orthologs",
              "*/*.emapper.orthologs"
            ]
          }
        },
        {
          "id": "files_workbook",
          "label": "Annotation workbook",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The workbook contains a header and the annotation data. With Excel and MD5, the fixture workbook contains one checksum column and matches the TSV data values.",
          "outputBinding": {
            "glob": [
              "*.emapper.annotations.xlsx",
              "*/*.emapper.annotations.xlsx"
            ]
          }
        },
        {
          "id": "files_decorated",
          "label": "GFF with annotation attributes",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read original feature coordinates and attached em_ attributes in column nine. The selected feature identifier must resolve to the query.",
          "outputBinding": {
            "glob": [
              "*.emapper.decorated.gff",
              "*/*.emapper.decorated.gff"
            ]
          }
        },
        {
          "id": "files_misses",
          "label": "Sequences missing from the cache",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The FASTA contains the full unmatched sequences. The verified all-hit run wrote an empty file.",
          "outputBinding": {
            "glob": [
              "*.emapper.no_annotations.fasta",
              "*/*.emapper.no_annotations.fasta"
            ]
          }
        },
        {
          "id": "files_predicted_fasta",
          "label": "Predicted coding sequences or proteins",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The FASTA contains gene predictions or extracted translated-search regions. Prodigal outputs protein; the translated-search route can emit coding DNA or, with translate, protein. Match the identifiers to the generated feature table.",
          "outputBinding": {
            "glob": [
              "*.emapper.genepred.fasta",
              "*/*.emapper.genepred.fasta"
            ]
          }
        },
        {
          "id": "files_predicted_gff",
          "label": "Predicted coding features",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the contig, source, one-based inclusive start/end, strand and attributes. Feature IDs depend on the prediction route.",
          "outputBinding": {
            "glob": [
              "*.emapper.genepred.gff",
              "*/*.emapper.genepred.gff"
            ]
          }
        },
        {
          "id": "files_pfam",
          "label": "Pfam domain matches",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read model, score, E-value and the query interval for each retained domain. Realignment and de novo domain search can assign different E-values for the same interval.",
          "outputBinding": {
            "glob": [
              "*.emapper.pfam",
              "*/*.emapper.pfam"
            ]
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Argument errors and backend failures can appear here. Inspect both output streams, the exit code and the expected files.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Informational messages, database errors and timing can appear on stdout. Quantitative annotations are in the named result files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Argument errors and backend failures can appear here. Inspect both output streams, the exit code and the expected files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Files outside the CWL working directory and one immediate subdirectory require separate retrieval. Failed or interrupted runs may leave intermediate directories or incomplete files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "list_taxa"
              }
            ]
          },
          {
            "key": "section-2",
            "label": "Execution Options",
            "inputs": [
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              }
            ]
          },
          {
            "key": "section-3",
            "label": "Input Data Options",
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "cache_file"
              },
              {
                "input": "data_dir"
              }
            ]
          },
          {
            "key": "section-4",
            "label": "Gene Prediction Options",
            "inputs": [
              {
                "input": "genepred"
              },
              {
                "input": "trans_table"
              },
              {
                "input": "training_genome"
              },
              {
                "input": "training_file"
              },
              {
                "input": "allow_overlaps"
              },
              {
                "input": "overlap_tol"
              }
            ]
          },
          {
            "key": "section-5",
            "label": "Search Options",
            "inputs": [
              {
                "input": "mode"
              }
            ]
          },
          {
            "key": "section-6",
            "label": "Search filtering common options",
            "inputs": [
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              }
            ]
          },
          {
            "key": "section-7",
            "label": "Diamond Search Options",
            "inputs": [
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "dmnd_frameshift"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "outfmt_short"
              },
              {
                "input": "dmnd_ignore_warnings"
              }
            ]
          },
          {
            "key": "section-8",
            "label": "MMseqs2 Search Options",
            "inputs": [
              {
                "input": "mmseqs_db"
              },
              {
                "input": "start_sens"
              },
              {
                "input": "sens_steps"
              },
              {
                "input": "final_sens"
              },
              {
                "input": "mmseqs_sub_mat"
              }
            ]
          },
          {
            "key": "section-9",
            "label": "HMMER Search Options",
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "usemem"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "report_no_hits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "Z"
              },
              {
                "input": "cut_ga"
              },
              {
                "input": "clean_overlaps"
              }
            ]
          },
          {
            "key": "section-10",
            "label": "Annotation Options",
            "inputs": [
              {
                "input": "no_annot"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "pfam_realign"
              },
              {
                "input": "md5"
              }
            ]
          },
          {
            "key": "section-11",
            "label": "Output options",
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "decorate_gff"
              },
              {
                "input": "decorate_gff_ID_field"
              },
              {
                "input": "excel"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-output-policy",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "override"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "override"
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
                          "input": "resume"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "resume"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The main parser accepts only one of override and resume.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
                          "input": "list_taxa"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "list_taxa"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            }
          },
          {
            "key": "training-output",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "training_file"
              }
            },
            "doc": "Training on a supplied genome requires a destination training file.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                    "input": "training_genome"
                  }
                }
              ]
            }
          },
          {
            "key": "seed-table",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "annotate_hits_table"
              }
            },
            "doc": "Explicit no_search annotation needs an existing hits table.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "no_search"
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
                          "input": "no_annot"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_annot"
                        },
                        "value": true
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "md5-queries",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            "doc": "A sequence checksum for no_search requires the corresponding input FASTA.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "no_search"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "md5"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "md5"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cache-source",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cache_file"
              }
            },
            "doc": "Cache mode requires a prior annotation table containing MD5 values.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "cache"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "cache-annotates",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "no_annot"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "no_annot"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Cache mode requires annotation to remain enabled.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "cache"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "hmm-target",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "db"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "db"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Main HMMER mode requires a named search database.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "hmmer"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "hmm-calling",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "genepred"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "genepred"
                  },
                  "value": "prodigal"
                }
              ]
            },
            "doc": "Genome or metagenome HMMER searches require a gene predictor. The search-based caller is incompatible.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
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
                        "input": "mode"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "hmmer"
                    }
                  ]
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "genome"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "metagenome"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "domain-queries",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "input"
              }
            },
            "doc": "Pfam realign and denovo require a query file.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                              "input": "list_taxa"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "list_taxa"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pfam_realign"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pfam_realign"
                          },
                          "value": "realign"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pfam_realign"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pfam_realign"
                          },
                          "value": "denovo"
                        }
                      ]
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "diamond-algorithm",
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
                        "input": "dmnd_algo"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dmnd_algo"
                      },
                      "value": "auto"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dmnd_algo"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dmnd_algo"
                      },
                      "value": "0"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dmnd_algo"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dmnd_algo"
                      },
                      "value": "1"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dmnd_algo"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "dmnd_algo"
                      },
                      "value": "ctg"
                    }
                  ]
                }
              ]
            },
            "doc": "Use one of the parser's four DIAMOND algorithm tokens.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "dmnd_algo"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read emapper-2.1.15, the expected database 5.0.2 and the installed database version. Without a production database the diagnostic can appear on stdout with exit zero.",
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
                "input": "data_dir"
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
                "doc": "Read emapper-2.1.15, the expected database 5.0.2 and the installed database version. Without a production database the diagnostic can appear on stdout with exit zero.",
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
                "key": "with-data",
                "doc": "Read the installed version from the supplied database.",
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
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-version-stdout",
              "query-version-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "taxa",
            "label": "List available taxonomic scopes",
            "doc": "Read tab-separated scope names, IDs, depth and ancestry on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "list_taxa"
              }
            ],
            "common": [
              {
                "input": "list_taxa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read tab-separated scope names, IDs, depth and ancestry on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "list_taxa"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-taxa",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "list_taxa"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "list_taxa"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-taxa-stdout",
              "query-taxa-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "protein",
            "label": "Annotate a protein FASTA",
            "doc": "Use prepared eggNOG v5.0.2 resources. Match the annotation row to its selected seed and original alignment.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "cpu"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "dmnd_ignore_warnings"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use prepared eggNOG v5.0.2 resources. Match the annotation row to its selected seed and original alignment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  }
                ]
              },
              {
                "key": "explicit-settings",
                "doc": "Use an explicitly supplied DIAMOND database and set the CPU count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "proteins"
                  },
                  {
                    "ref": {
                      "input": "dmnd_db"
                    },
                    "value": {
                      "class": "File",
                      "location": "housekeeping.dmnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "search-thresholds",
                "doc": "Apply identity, coverage, E-value and score filters to the full alignment output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "pident"
                    },
                    "value": 80.0
                  },
                  {
                    "ref": {
                      "input": "query_cover"
                    },
                    "value": 70.0
                  },
                  {
                    "ref": {
                      "input": "subject_cover"
                    },
                    "value": 70.0
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.001
                  },
                  {
                    "ref": {
                      "input": "score"
                    },
                    "value": 40.0
                  }
                ]
              },
              {
                "key": "sensitivity",
                "doc": "Choose a scoring matrix and a supported gap-cost pair.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "BLOSUM62"
                  },
                  {
                    "ref": {
                      "input": "gapopen"
                    },
                    "value": 11
                  },
                  {
                    "ref": {
                      "input": "gapextend"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sensmode"
                    },
                    "value": "sensitive"
                  },
                  {
                    "ref": {
                      "input": "dmnd_iterate"
                    },
                    "value": "no"
                  }
                ]
              },
              {
                "key": "indexing",
                "doc": "Select an explicit DIAMOND index algorithm and processing dimensions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "dmnd_algo"
                    },
                    "value": "0"
                  },
                  {
                    "ref": {
                      "input": "dmnd_block_size"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "dmnd_index_chunks"
                    },
                    "value": 4
                  }
                ]
              },
              {
                "key": "locations",
                "doc": "Use the writable working directory for results and temporary files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "temp_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mp_start_method"
                    },
                    "value": "spawn"
                  }
                ]
              },
              {
                "key": "replace",
                "doc": "Replace the outputs of a prior run in a disposable directory under the same project name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "override"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dmnd_ignore_warnings"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume with the same query, database, previous prefix and output directory. Only use compatible previously written results.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "scratch",
                "doc": "Provide a separate writable scratch directory. Successful execution moves the final files back to the output directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "scratch_dir"
                    },
                    "value": "scratch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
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
                              "input": "itype"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "itype"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "itype"
                              },
                              "value": "proteins"
                            }
                          ]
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cds",
            "label": "Search coding DNA without pretranslation",
            "doc": "Use a coding FASTA. In this DIAMOND blastx example the seed's query range is in nucleotides and the target range in amino acids.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "trans_table"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "dmnd_frameshift"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a coding FASTA. In this DIAMOND blastx example the seed's query range is in nucleotides and the target range in amino acids.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "CDS"
                  }
                ]
              },
              {
                "key": "genetic-code",
                "doc": "Pass bacterial genetic code 11 to the translated search.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "CDS"
                  },
                  {
                    "ref": {
                      "input": "trans_table"
                    },
                    "value": "11"
                  }
                ]
              },
              {
                "key": "frameshift",
                "doc": "Search coding DNA in one DIAMOND pass with a frameshift penalty of 15. The released test input returned one full-length seed with this combination.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "CDS"
                  },
                  {
                    "ref": {
                      "input": "dmnd_frameshift"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "dmnd_iterate"
                    },
                    "value": "no"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cds",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "CDS"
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
                              "input": "translate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "translate"
                            },
                            "value": true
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "translated-cds",
            "label": "Translate coding DNA before search",
            "doc": "Translate the supplied CDS to protein and search the matching protein database. The query coordinates are now protein positions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "trans_table"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Translate the supplied CDS to protein and search the matching protein database. The query coordinates are now protein positions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "CDS"
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-translated-cds",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "CDS"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "translate"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "translate"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "contig-search",
            "label": "Infer coding regions from translated alignments",
            "doc": "Supply contigs with matching reference proteins. Read gene-prediction GFF and FASTA alongside the seed and annotation tables.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "genepred"
              },
              {
                "input": "translate"
              },
              {
                "input": "decorate_gff"
              },
              {
                "input": "allow_overlaps"
              },
              {
                "input": "overlap_tol"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "trans_table"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "genepred"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply contigs with matching reference proteins. Read gene-prediction GFF and FASTA alongside the seed and annotation tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "genepred"
                    },
                    "value": "search"
                  }
                ]
              },
              {
                "key": "protein-regions",
                "doc": "Write translated predicted regions and annotate the resulting GFF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "genome"
                  },
                  {
                    "ref": {
                      "input": "genepred"
                    },
                    "value": "search"
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "decorate_gff"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "allow_overlaps"
                    },
                    "value": "none"
                  },
                  {
                    "ref": {
                      "input": "overlap_tol"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-contig-search",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "genome"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genepred"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "genepred"
                          },
                          "value": "search"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations",
              "predicted-fasta",
              "predicted-gff",
              "decorated"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "predict-on-contigs",
            "label": "Call genes on metagenomic contigs",
            "doc": "Use the packaged Prodigal from the mapper's gene-calling mode, then annotate its proteins. Read the caller's feature IDs and the protein query IDs in their original products.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "genepred"
              },
              {
                "input": "decorate_gff"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "training_genome"
              },
              {
                "input": "training_file"
              },
              {
                "input": "trans_table"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "itype"
              },
              {
                "input": "genepred"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the packaged Prodigal from the mapper's gene-calling mode, then annotate its proteins. Read the caller's feature IDs and the protein query IDs in their original products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "metagenome"
                  },
                  {
                    "ref": {
                      "input": "genepred"
                    },
                    "value": "prodigal"
                  }
                ]
              },
              {
                "key": "decorate",
                "doc": "Add matched annotations to features from the gene caller.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "metagenome"
                  },
                  {
                    "ref": {
                      "input": "genepred"
                    },
                    "value": "prodigal"
                  },
                  {
                    "ref": {
                      "input": "decorate_gff"
                    },
                    "value": "yes"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-predict-on-contigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "itype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "itype"
                          },
                          "value": "metagenome"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "genepred"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "genepred"
                          },
                          "value": "prodigal"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations",
              "predicted-fasta",
              "predicted-gff",
              "decorated"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "search-only",
            "label": "Search and save seed orthologs",
            "doc": "Run the DIAMOND search and save its hit and seed tables. A matching search database suffices when the functional transfer and ortholog report are both disabled.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              },
              {
                "input": "input"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "output"
              },
              {
                "input": "no_annot"
              },
              {
                "input": "outfmt_short"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              }
            ],
            "common": [
              {
                "input": "mode"
              },
              {
                "input": "input"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "output"
              },
              {
                "input": "no_annot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the DIAMOND search and save its hit and seed tables. A matching search database suffices when the functional transfer and ortholog report are both disabled.",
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
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "dmnd_db"
                    },
                    "value": {
                      "class": "File",
                      "location": "housekeeping.dmnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "no_annot"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "short",
                "doc": "Request only query, target, E-value and score for raw hits.",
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
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "dmnd_db"
                    },
                    "value": {
                      "class": "File",
                      "location": "housekeeping.dmnd"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "no_annot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "outfmt_short"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-search-only",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dmnd_db"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "no_annot"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_annot"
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
                              "input": "report_orthologs"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "report_orthologs"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "mmseqs",
            "label": "Annotate using an MMseqs search",
            "doc": "Supply the eggNOG data directory with mmseqs/mmseqs.db and its side files. Read the MMseqs hit and selected-seed tables before interpreting annotation.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "start_sens"
              },
              {
                "input": "sens_steps"
              },
              {
                "input": "final_sens"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "mmseqs_db"
              },
              {
                "input": "mmseqs_sub_mat"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the eggNOG data directory with mmseqs/mmseqs.db and its side files. Read the MMseqs hit and selected-seed tables before interpreting annotation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "mmseqs"
                  }
                ]
              },
              {
                "key": "sensitivity",
                "doc": "Set the initial and final sensitivity and the number of search steps.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "mmseqs"
                  },
                  {
                    "ref": {
                      "input": "start_sens"
                    },
                    "value": 3.0
                  },
                  {
                    "ref": {
                      "input": "sens_steps"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "final_sens"
                    },
                    "value": 7.0
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "explicit-db",
                "doc": "Make the whole MMseqs database accessible under the declared prefix and use the backend's amino-acid and nucleotide substitution matrices.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "mmseqs"
                  },
                  {
                    "ref": {
                      "input": "mmseqs_db"
                    },
                    "value": "eggnog-data/mmseqs/mmseqs.db"
                  },
                  {
                    "ref": {
                      "input": "mmseqs_sub_mat"
                    },
                    "value": "aa:blosum62.out,nucl:nucleotide.out"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mmseqs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "mmseqs"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "hmm-seed",
            "label": "Search a named eggNOG HMM database and refine the seed",
            "doc": "Supply a named taxonomy database such as bact with the pressed models, ID map and orthogroup FASTA files required to refine a model hit into a seed. The profile score and the refined seed score are different measurements.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "db"
              },
              {
                "input": "itype"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "usemem"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "report_no_hits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "Z"
              },
              {
                "input": "cut_ga"
              },
              {
                "input": "clean_overlaps"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "translate"
              },
              {
                "input": "evalue"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a named taxonomy database such as bact with the pressed models, ID map and orthogroup FASTA files required to refine a model hit into a seed. The profile score and the refined seed score are different measurements.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "bact"
                  }
                ]
              },
              {
                "key": "coding-dna",
                "doc": "Use coding DNA. The main HMM route enables translation for CDS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "bact"
                  },
                  {
                    "ref": {
                      "input": "itype"
                    },
                    "value": "CDS"
                  }
                ]
              },
              {
                "key": "hit-policy",
                "doc": "Search profiles on disk, report at most one match per query and include queries with no HMM matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "hmmer"
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "bact"
                  },
                  {
                    "ref": {
                      "input": "qtype"
                    },
                    "value": "seq"
                  },
                  {
                    "ref": {
                      "input": "dbtype"
                    },
                    "value": "hmmdb"
                  },
                  {
                    "ref": {
                      "input": "maxhits"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "report_no_hits"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "maxseqlen"
                    },
                    "value": 5000
                  },
                  {
                    "ref": {
                      "input": "Z"
                    },
                    "value": 40000000
                  },
                  {
                    "ref": {
                      "input": "clean_overlaps"
                    },
                    "value": "none"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-hmm-seed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "hmmer"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "novel-families",
            "label": "Query the separate novel-family databases",
            "doc": "Use matching novel_fams.dmnd and novel_fams.pkl. A completed query can produce no matches and no data rows in the annotation table, as with the released housekeeping example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "pident"
              },
              {
                "input": "query_cover"
              },
              {
                "input": "subject_cover"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "dmnd_algo"
              },
              {
                "input": "dmnd_db"
              },
              {
                "input": "sensmode"
              },
              {
                "input": "dmnd_iterate"
              },
              {
                "input": "matrix"
              },
              {
                "input": "gapopen"
              },
              {
                "input": "gapextend"
              },
              {
                "input": "dmnd_block_size"
              },
              {
                "input": "dmnd_index_chunks"
              },
              {
                "input": "dmnd_ignore_warnings"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use matching novel_fams.dmnd and novel_fams.pkl. A completed query can produce no matches and no data rows in the annotation table, as with the released housekeeping example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "novel_fams"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-novel-families",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "novel_fams"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hits",
              "seeds",
              "annotations"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "existing-seeds",
            "label": "Annotate an existing seed table",
            "doc": "Provide at least four tab-separated fields per query, explicit no_search mode and the matching annotation/taxonomy databases. A sequence file is unnecessary for ordinary functional transfer.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide at least four tab-separated fields per query, explicit no_search mode and the matching annotation/taxonomy databases. A sequence file is unnecessary for ordinary functional transfer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  }
                ]
              },
              {
                "key": "four-fields",
                "doc": "Use a four-column seed table with invocation comments suppressed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "four-fields.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_file_comments"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "taxonomic-scope",
                "doc": "Restrict transfer to bacterial scope and experimental GO evidence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "tax_scope"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "tax_scope_mode"
                    },
                    "value": "inner_broadest"
                  },
                  {
                    "ref": {
                      "input": "go_evidence"
                    },
                    "value": "experimental"
                  },
                  {
                    "ref": {
                      "input": "target_orthologs"
                    },
                    "value": "one2one"
                  },
                  {
                    "ref": {
                      "input": "dbmem"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "seed-filter",
                "doc": "A valid run may yield no functional rows when the seed falls below the specified score.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "seed_ortholog_score"
                    },
                    "value": 800.0
                  },
                  {
                    "ref": {
                      "input": "seed_ortholog_evalue"
                    },
                    "value": 0.001
                  }
                ]
              },
              {
                "key": "taxon-list",
                "doc": "Include three taxa found in the bundled test database, exclude one of them, and inspect the asterisk on each member selected for annotation in the ortholog report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_taxa"
                    },
                    "value": "1000565,76114,62928"
                  },
                  {
                    "ref": {
                      "input": "excluded_taxa"
                    },
                    "value": "62928"
                  },
                  {
                    "ref": {
                      "input": "report_orthologs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-existing-seeds",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotate_hits_table"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "no_search"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotations",
              "orthologs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "checksum",
            "label": "Create checksum-bearing annotation for later reuse",
            "doc": "Supply the original protein FASTA and its seed table. Read the final data field in the TSV. When writing Excel too, check the TSV header width against each data row.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "input"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "go_evidence"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "input"
              },
              {
                "input": "md5"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the original protein FASTA and its seed table. Read the final data field in the TSV. When writing Excel too, check the TSV header width against each data row.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "md5"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rich-reports",
                "doc": "Write an XLSX and the ortholog relationship report alongside checksummed TSV data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "md5"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "excel"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "report_orthologs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-checksum",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotate_hits_table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "no_search"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "md5"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "md5"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotations",
              "workbook",
              "orthologs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "decorate-features",
            "label": "Decorate an existing GFF",
            "doc": "Make the named GFF available to the wrapper under exactly the supplied path. Match its ID attribute to the query identifiers in the seed table and inspect the attached attributes in column nine.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "decorate_gff"
              },
              {
                "input": "decorate_gff_ID_field"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "input"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "decorate_gff"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Make the named GFF available to the wrapper under exactly the supplied path. Match its ID attribute to the query identifiers in the seed table and inspect the attached attributes in column nine.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "decorate_gff"
                    },
                    "value": "features.gff"
                  }
                ]
              },
              {
                "key": "select-id",
                "doc": "Select the existing GFF ID attribute explicitly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "decorate_gff"
                    },
                    "value": "features.gff"
                  },
                  {
                    "ref": {
                      "input": "decorate_gff_ID_field"
                    },
                    "value": "ID"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-decorate-features",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotate_hits_table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "decorate_gff"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "no_search"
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
                              "input": "decorate_gff"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "decorate_gff"
                            },
                            "value": "yes"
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
                              "input": "decorate_gff"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "decorate_gff"
                            },
                            "value": "no"
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotations",
              "decorated"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "pfam",
            "label": "Check or discover Pfam domains",
            "doc": "Use query sequences, a seed table and matching Pfam resources. Read domain coordinates and E-values in .emapper.pfam.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "input"
              },
              {
                "input": "pfam_realign"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "dbmem"
              },
              {
                "input": "seed_ortholog_evalue"
              },
              {
                "input": "seed_ortholog_score"
              },
              {
                "input": "tax_scope"
              },
              {
                "input": "tax_scope_mode"
              },
              {
                "input": "target_orthologs"
              },
              {
                "input": "target_taxa"
              },
              {
                "input": "excluded_taxa"
              },
              {
                "input": "report_orthologs"
              },
              {
                "input": "go_evidence"
              },
              {
                "input": "md5"
              },
              {
                "input": "excel"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "usemem"
              },
              {
                "input": "timeout_load_server"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "mode"
              },
              {
                "input": "annotate_hits_table"
              },
              {
                "input": "input"
              },
              {
                "input": "pfam_realign"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use query sequences, a seed table and matching Pfam resources. Read domain coordinates and E-values in .emapper.pfam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pfam_realign"
                    },
                    "value": "realign"
                  }
                ]
              },
              {
                "key": "all-domains",
                "doc": "Search the available Pfam database de novo.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "no_search"
                  },
                  {
                    "ref": {
                      "input": "annotate_hits_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "seeds.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "pfam_realign"
                    },
                    "value": "denovo"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pfam",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotate_hits_table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "no_search"
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "pfam_realign"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "pfam_realign"
                              },
                              "value": "realign"
                            }
                          ]
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "pfam_realign"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "pfam_realign"
                              },
                              "value": "denovo"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotations",
              "pfam"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "cache",
            "label": "Reuse existing checksum-bearing annotations",
            "doc": "Supply the prior annotation TSV and the query FASTA. Read matched annotations and the FASTA of unmatched sequences. The latter can exist and be empty.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "cache_file"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "itype"
              },
              {
                "input": "translate"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "output"
              },
              {
                "input": "input"
              },
              {
                "input": "mode"
              },
              {
                "input": "cache_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the prior annotation TSV and the query FASTA. Read matched annotations and the FASTA of unmatched sequences. The latter can exist and be empty.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cache"
                  },
                  {
                    "ref": {
                      "input": "cache_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "prior.annotations"
                    }
                  }
                ]
              },
              {
                "key": "empty-cache",
                "doc": "Use a compatible header-only cache to return the entire query in the unmatched FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "input"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cache"
                  },
                  {
                    "ref": {
                      "input": "cache_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "empty.annotations"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cache",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cache_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "cache"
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
                              "input": "no_annot"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "no_annot"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "annotations",
              "misses"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Informational messages, database errors and timing can appear on stdout. Quantitative annotations are in the named result files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argument errors and backend failures can appear here. Inspect both output streams, the exit code and the expected files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "annotations",
            "label": "Functional annotation table",
            "doc": "Read the #query header and non-comment TSV rows for seed, E-value, score, clade, COG category and inferred terms. A valid run can have zero data rows. With MD5 and Excel together the tested text header repeats md5 while each row has one checksum.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "hits",
            "label": "Raw search matches",
            "doc": "Read this engine-specific tab-separated table for raw alignment or model matches. DIAMOND short output has four columns. Direct CDS blastx query coordinates are nucleotides; pretranslated CDS query coordinates are amino acids. A failed HMM run can leave this file alone.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "seeds",
            "label": "Selected seed orthologs",
            "doc": "Read query, chosen target, E-value and score. The ordinary DIAMOND/MMseqs table can also include coordinates, identity and percent coverage. HMM profile matches and the refined seed can have different IDs and scores.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "orthologs",
            "label": "Reported orthologs",
            "doc": "Read the relationship type to identify the seed. The report also lists candidate members outside the selected taxa. An asterisk before an individual ortholog ID marks a member selected for functional annotation.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "report_orthologs"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "report_orthologs"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "workbook",
            "label": "Annotation workbook",
            "doc": "The workbook contains a header and the annotation data. With Excel and MD5, the fixture workbook contains one checksum column and matches the TSV data values.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "excel"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "excel"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "decorated",
            "label": "GFF with annotation attributes",
            "doc": "Read original feature coordinates and attached em_ attributes in column nine. The selected feature identifier must resolve to the query.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "decorate_gff"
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
                          "input": "decorate_gff"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "decorate_gff"
                        },
                        "value": "no"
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
                          "input": "mode"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "mode"
                        },
                        "value": "cache"
                      }
                    ]
                  }
                }
              ]
            }
          },
          {
            "key": "misses",
            "label": "Sequences missing from the cache",
            "doc": "The FASTA contains the full unmatched sequences. The verified all-hit run wrote an empty file.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "mode"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "cache"
                }
              ]
            }
          },
          {
            "key": "predicted-fasta",
            "label": "Predicted coding sequences or proteins",
            "doc": "The FASTA contains gene predictions or extracted translated-search regions. Prodigal outputs protein; the translated-search route can emit coding DNA or, with translate, protein. Match the identifiers to the generated feature table.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "predicted-gff",
            "label": "Predicted coding features",
            "doc": "Read the contig, source, one-based inclusive start/end, strand and attributes. Feature IDs depend on the prediction route.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "pfam",
            "label": "Pfam domain matches",
            "doc": "Read model, score, E-value and the query interval for each retained domain. Realignment and de novo domain search can assign different E-values for the same interval.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pfam_realign"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pfam_realign"
                      },
                      "value": "realign"
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pfam_realign"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pfam_realign"
                      },
                      "value": "denovo"
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for emapper.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          },
          {
            "key": "query-version-stdout",
            "label": "Native version",
            "doc": "Read the program and dependency versions on stdout. A missing database can also produce a diagnostic there and an unknown installed database version. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          },
          {
            "key": "query-version-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/emapper-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          },
          {
            "key": "query-taxa-stdout",
            "label": "Taxonomic scope table",
            "doc": "Read tab-separated scope names, IDs, depth and ancestry on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          },
          {
            "key": "query-taxa-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/emapper.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
      "id": "#download-data",
      "class": "CommandLineTool",
      "label": "Plan or prepare an eggNOG database directory",
      "doc": "Choose an existing writable destination. Print the resource plan offline, or run the acquisition task with access to the release's database servers and sufficient storage. This release prepares annotation and taxonomy data and, by default, the DIAMOND database.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "download_eggnog_data.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "skip_diamond",
          "label": "Skip the DIAMOND database",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-D"
          },
          "doc": "Purpose: Exclude the standard protein DIAMOND database from this preparation.\nValue: A switch with no following argument.\nIf omitted: Include the normal DIAMOND database when missing.\nConditions: Does not exclude annotation, taxonomy or explicitly requested alternative resource sets.\nExample: Enable -D.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          },
          "taffish:nativeDefault": {
            "doc": "Include the normal DIAMOND database when missing."
          }
        },
        {
          "id": "novel_fams",
          "label": "Novel-family resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-F"
          },
          "doc": "Purpose: Include the additional DIAMOND database and annotation lookup used by novel_fams.\nValue: A switch with no following argument.\nIf omitted: Skip the additional novel-family database set.\nConditions: Supply a writable database directory. Real transfer needs network access and storage.\nExample: Enable -F.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          },
          "taffish:nativeDefault": {
            "doc": "Skip the additional novel-family database set."
          }
        },
        {
          "id": "pfam",
          "label": "Pfam resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-P"
          },
          "doc": "Purpose: Include the Pfam HMMs and associated files used by domain realignment.\nValue: A switch with no following argument.\nIf omitted: Leave the Pfam database out of the request.\nConditions: Needed for realign and denovo domain searches.\nExample: Enable -P.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          },
          "taffish:nativeDefault": {
            "doc": "Leave the Pfam database out of the request."
          }
        },
        {
          "id": "mmseqs",
          "label": "MMseqs search resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-M"
          },
          "doc": "Purpose: Include the MMseqs database used in mmseqs search mode.\nValue: A switch with no following argument.\nIf omitted: Leave the MMseqs database out of the request.\nConditions: May be combined with skip_diamond when only the alternative backend is wanted.\nExample: Enable -M.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          },
          "taffish:nativeDefault": {
            "doc": "Leave the MMseqs database out of the request."
          }
        },
        {
          "id": "hmmer",
          "label": "Taxon-specific HMM resources",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-H"
          },
          "doc": "Purpose: Prepare profile and sequence resources for a selected eggNOG taxonomic database.\nValue: A switch with no following argument.\nIf omitted: Leave taxon-specific HMM resources out of the request.\nConditions: Give the release's taxon selector with -d. Even simulation can create the corresponding local directory.\nExample: Enable -H.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          },
          "taffish:nativeDefault": {
            "doc": "Leave taxon-specific HMM resources out of the request."
          }
        },
        {
          "id": "hmmer_dbs",
          "label": "HMM resource taxon",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the remote taxonomic resource used for the HMM preparation.\nValue: One taxon resource identifier accepted by this database release.\nIf omitted: Supply a taxon when requesting HMM resources.\nConditions: Use with -H. The tested simulation produced a plan for bact. The actual service availability was not tested.\nExample: -d bact",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "Supply a taxon when requesting HMM resources."
          }
        },
        {
          "id": "dbname",
          "label": "Local HMM directory name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--dbname",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the local database label used beneath the hmmer directory.\nValue: One directory basename.\nIf omitted: With -y use the supplied resource taxon as the name. Interactive mode can ask for a name.\nConditions: Applies when requesting the taxon-specific HMM database.\nExample: --dbname bact",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbname"
          },
          "taffish:nativeDefault": {
            "doc": "With -y use the supplied resource taxon as the name. Interactive mode can ask for a name."
          }
        },
        {
          "id": "allyes",
          "label": "Accept resource prompts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-y"
          },
          "doc": "Purpose: Answer yes to the program's database preparation prompts.\nValue: A switch with no following argument.\nIf omitted: The helper can prompt for missing resources. An unattended run must provide them or explicitly choose non-interactive operation.\nConditions: The download helper needs this for unattended planning or transfer. Building from two already supplied source files needs no download.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          },
          "taffish:nativeDefault": {
            "doc": "The helper can prompt for missing resources. An unattended run must provide them or explicitly choose non-interactive operation."
          }
        },
        {
          "id": "force",
          "label": "Repeat database downloads",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-f"
          },
          "doc": "Purpose: Request preparation even when matching database files already exist.\nValue: A switch with no following argument.\nIf omitted: Skip recognized databases already present.\nConditions: Real transfer can replace local resource files. Inspect the plan and destination.\nExample: Enable -f.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          },
          "taffish:nativeDefault": {
            "doc": "Skip recognized databases already present."
          }
        },
        {
          "id": "simulate",
          "label": "Print a download plan",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-s"
          },
          "doc": "Purpose: Print the commands the helper would execute without transferring payloads.\nValue: A switch with no following argument.\nIf omitted: Carry out the selected transfers if confirmed and reachable.\nConditions: Use -y for a noninteractive run. Simulating HMM acquisition can still create empty directories.\nExample: Enable -s.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          },
          "taffish:nativeDefault": {
            "doc": "Carry out the selected transfers if confirmed and reachable."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce skip messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress some messages about existing or unselected databases.\nValue: A switch with no following argument.\nIf omitted: Include the usual skip messages.\nConditions: The fixed helper can still print progress, final messages and planned commands.\nExample: Enable -q.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q"
          },
          "taffish:nativeDefault": {
            "doc": "Include the usual skip messages."
          }
        },
        {
          "id": "data_dir",
          "label": "Database preparation directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 13,
            "prefix": "--data_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the persistent directory to examine or populate with database resources.\nValue: An existing writable directory path visible to the wrapper. Supply . for a prepared writable job directory.\nIf omitted: Use EGGNOG_DATA_DIR when set, otherwise the installation data directory. The installed directory may be read-only.\nConditions: The job must have write access. CWL input staging alone does not supply a persistent writable destination.\nExample: --data_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--data_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use EGGNOG_DATA_DIR when set, otherwise the installation data directory. The installed directory may be read-only."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reads as progress, skip messages and, in simulation mode, the commands that would retrieve data.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Network, filesystem or external-command diagnostics may be reported here. Real transfers were not run in the offline tests.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reads as progress, skip messages and, in simulation mode, the commands that would retrieve data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Network, filesystem or external-command diagnostics may be reported here. Real transfers were not run in the offline tests."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "External or pre-existing persistent directory contents are side effects and cannot be collected generically by this form. Check their contents directly."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "skip_diamond"
              },
              {
                "input": "novel_fams"
              },
              {
                "input": "pfam"
              },
              {
                "input": "mmseqs"
              },
              {
                "input": "hmmer"
              },
              {
                "input": "hmmer_dbs"
              },
              {
                "input": "dbname"
              },
              {
                "input": "allyes"
              },
              {
                "input": "force"
              },
              {
                "input": "simulate"
              },
              {
                "input": "quiet"
              },
              {
                "input": "data_dir"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "plan",
            "label": "Plan database preparation offline",
            "doc": "Print the default resource plan in an existing writable directory. Explicit confirmation avoids reading stdin. No transfer occurs in simulation.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "simulate"
              },
              {
                "input": "allyes"
              },
              {
                "input": "mmseqs"
              },
              {
                "input": "pfam"
              },
              {
                "input": "skip_diamond"
              },
              {
                "input": "hmmer"
              },
              {
                "input": "hmmer_dbs"
              },
              {
                "input": "dbname"
              },
              {
                "input": "novel_fams"
              },
              {
                "input": "quiet"
              },
              {
                "input": "force"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "simulate"
              },
              {
                "input": "allyes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the default resource plan in an existing writable directory. Explicit confirmation avoids reading stdin. No transfer occurs in simulation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "simulate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "alternative",
                "doc": "Include MMseqs and Pfam and skip the standard DIAMOND database.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "simulate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mmseqs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pfam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_diamond"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "hmm",
                "doc": "Report the HMM resources for a chosen database name. This simulation can create empty local directories.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "simulate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hmmer"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hmmer_dbs"
                    },
                    "value": "bact"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "bact"
                  }
                ]
              },
              {
                "key": "recheck",
                "doc": "Print a quiet plan requesting novel-family resources even if data are present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "simulate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "novel_fams"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-plan",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "simulate"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "simulate"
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
                            "input": "allyes"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "allyes"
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "hmmer"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "hmmer"
                                },
                                "value": true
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
                                "input": "hmmer_dbs"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "hmmer_dbs"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "acquire",
            "label": "Prepare an external database directory",
            "doc": "Select an existing writable destination and accept the desired downloads. The service requires external connectivity and sufficient storage. Only argument binding and simulation were tested for acquisition.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "allyes"
              },
              {
                "input": "hmmer"
              },
              {
                "input": "hmmer_dbs"
              },
              {
                "input": "dbname"
              },
              {
                "input": "skip_diamond"
              },
              {
                "input": "pfam"
              },
              {
                "input": "mmseqs"
              },
              {
                "input": "novel_fams"
              },
              {
                "input": "quiet"
              },
              {
                "input": "force"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "allyes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select an existing writable destination and accept the desired downloads. The service requires external connectivity and sufficient storage. Only argument binding and simulation were tested for acquisition.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "eggnog-data"
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-acquire",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "allyes"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "allyes"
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
                              "input": "simulate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "simulate"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "hmmer"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "hmmer"
                                },
                                "value": true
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
                                "input": "hmmer_dbs"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "hmmer_dbs"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Reads as progress, skip messages and, in simulation mode, the commands that would retrieve data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Network, filesystem or external-command diagnostics may be reported here. Real transfers were not run in the offline tests.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "database",
            "label": "Database preparation directory",
            "doc": "The existing target directory may acquire annotation, taxonomy and selected search data. HMM download simulation can create local directories even when it writes no data files.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for download_eggnog_data.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/download_eggnog_data-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/download_eggnog_data.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
      "id": "#create-database",
      "class": "CommandLineTool",
      "label": "Build a lineage-filtered protein search database",
      "doc": "Provide e5.proteomes.faa and e5.taxid_info.tsv in one writable directory, select lineages by ID or by name, and choose a database name. The builder selects references and writes DIAMOND or MMseqs data in that directory. The source files are written by other preparation steps.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "create_dbs.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "mode",
          "label": "Database format to build",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "diamond",
                "mmseqs"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-m"
          },
          "doc": "Purpose: Select the format for the locally filtered reference proteins.\nValue: diamond builds one .dmnd file. mmseqs builds a database directory containing a prefix and side files.\nIf omitted: The released program uses diamond.\nConditions: This program builds a resource from existing reference proteins and a taxonomy table.\nExample: -m diamond",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses diamond."
          }
        },
        {
          "id": "skip_mmseqs_index",
          "label": "Skip MMseqs search indexing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-x"
          },
          "doc": "Purpose: Create the MMseqs database but omit the optional search-index construction stage.\nValue: A switch with no following argument.\nIf omitted: Build the additional MMseqs search index in mmseqs mode.\nConditions: Only affects mmseqs format. Primary database files, its record index and lookup can still be present.\nExample: Enable -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          },
          "taffish:nativeDefault": {
            "doc": "Build the additional MMseqs search index in mmseqs mode."
          }
        },
        {
          "id": "dbname",
          "label": "New database name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--dbname",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the filtered search database and its temporary FASTA.\nValue: A non-empty basename. diamond creates NAME.dmnd. MMseqs uses NAME.mmseqs/NAME.mmseqs.\nIf omitted: This helper reports that a prefix is required.\nConditions: Choose a new name in the writable destination. A same-name intermediate FASTA can be replaced and removed.\nExample: --dbname housekeeping",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbname"
          },
          "taffish:nativeDefault": {
            "doc": "This helper reports that a prefix is required."
          }
        },
        {
          "id": "taxids",
          "label": "Select lineages by taxon ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--taxids",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep proteins whose lineage contains any of the requested numeric taxonomy identifiers.\nValue: One comma-separated argument of taxonomic IDs.\nIf omitted: Provide the alternative taxa selector.\nConditions: Choose exactly one of taxids and taxa. Supply e5.proteomes.faa and e5.taxid_info.tsv for offline use.\nExample: --taxids 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxids"
          },
          "taffish:nativeDefault": {
            "doc": "Provide the alternative taxa selector."
          }
        },
        {
          "id": "taxa",
          "label": "Select lineages by taxon name",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--taxa",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep proteins whose lineage contains any of the supplied names.\nValue: One comma-separated argument of names matching the lineage-name column.\nIf omitted: Provide the alternative taxids selector.\nConditions: Choose exactly one of taxa and taxids. Matching uses the names from the supplied taxonomy table.\nExample: --taxa Bacteria",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxa"
          },
          "taffish:nativeDefault": {
            "doc": "Provide the alternative taxids selector."
          }
        },
        {
          "id": "data_dir",
          "label": "Database preparation directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--data_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the persistent directory to examine or populate with database resources.\nValue: An existing writable directory path visible to the wrapper. Supply . for a prepared writable job directory.\nIf omitted: Use EGGNOG_DATA_DIR when set, otherwise the installation data directory. The installed directory may be read-only.\nConditions: The job must have write access. CWL input staging alone does not supply a persistent writable destination.\nExample: --data_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--data_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use EGGNOG_DATA_DIR when set, otherwise the installation data directory. The installed directory may be read-only."
          }
        },
        {
          "id": "allyes",
          "label": "Accept resource prompts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-y"
          },
          "doc": "Purpose: Answer yes to the program's database preparation prompts.\nValue: A switch with no following argument.\nIf omitted: The helper can prompt for missing resources. An unattended run must provide them or explicitly choose non-interactive operation.\nConditions: The download helper needs this for unattended planning or transfer. Building from two already supplied source files needs no download.\nExample: Enable -y.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          },
          "taffish:nativeDefault": {
            "doc": "The helper can prompt for missing resources. An unattended run must provide them or explicitly choose non-interactive operation."
          }
        },
        {
          "id": "simulate",
          "label": "Simulate reference acquisition",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-s"
          },
          "doc": "Purpose: Suppress downloads and skip parts of protein/taxonomy parsing.\nValue: A switch with no following argument.\nIf omitted: Read/filter the supplied source files and run the selected builder.\nConditions: This option still called the database builder with the prepared-file fixture and exited 1. Use a disposable destination. It is unsuitable as a guarantee of a side-effect-free build preview.\nExample: Enable -s.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          },
          "taffish:nativeDefault": {
            "doc": "Read/filter the supplied source files and run the selected builder."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Shows the selected reference paths and backend command. Invalid or conflicting lineage selectors can be diagnosed on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "diamond_databases",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Created DIAMOND databases",
          "doc": "Matches .dmnd files in the job directory or one immediate child. An external destination requires separate retrieval.",
          "outputBinding": {
            "glob": [
              "*.dmnd",
              "*/*.dmnd"
            ]
          }
        },
        {
          "id": "mmseqs_directories",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "MMseqs database directories",
          "doc": "Collect a new database directory directly under the job directory. Keep its prefix and side files together. Retrieve nested or external destinations separately.",
          "outputBinding": {
            "glob": "*.mmseqs"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Shows counts, progress and requested database location. Total sequences selected counts wrapped sequence lines in this release. Check the actual database metadata or lookup for its record count.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Shows the selected reference paths and backend command. Invalid or conflicting lineage selectors can be diagnosed on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Shows counts, progress and requested database location. Total sequences selected counts wrapped sequence lines in this release. Check the actual database metadata or lookup for its record count."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "External or pre-existing persistent directory contents are side effects and cannot be collected generically by this form. Check their contents directly."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "mode"
              },
              {
                "input": "skip_mmseqs_index"
              },
              {
                "input": "dbname"
              },
              {
                "input": "taxids"
              },
              {
                "input": "taxa"
              },
              {
                "input": "data_dir"
              },
              {
                "input": "allyes"
              },
              {
                "input": "simulate"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "lineage-selector",
            "severity": "error",
            "assert": {
              "op": "any",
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
                            "input": "taxa"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "taxa"
                          },
                          "value": ""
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
                              "input": "taxids"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "taxids"
                            },
                            "value": ""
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "taxids"
                          }
                        },
                        {
                          "op": "ne",
                          "ref": {
                            "input": "taxids"
                          },
                          "value": ""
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
                              "input": "taxa"
                            }
                          },
                          {
                            "op": "ne",
                            "ref": {
                              "input": "taxa"
                            },
                            "value": ""
                          }
                        ]
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Supply exactly one nonempty list of lineage names or lineage IDs.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
          },
          {
            "key": "database-basename",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dbname"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dbname"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Supply a nonempty basename for the new database.",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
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
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diamond",
            "label": "Build a DIAMOND search database",
            "doc": "Before starting, make e5.proteomes.faa and e5.taxid_info.tsv available in the writable destination. The selected lineage can be a name or numeric ID. Read the created database or lookup to count records when FASTA sequences are wrapped.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "mode"
              },
              {
                "input": "dbname"
              },
              {
                "input": "taxids"
              },
              {
                "input": "taxa"
              },
              {
                "input": "allyes"
              },
              {
                "input": "simulate"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "mode"
              },
              {
                "input": "dbname"
              },
              {
                "input": "taxids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Before starting, make e5.proteomes.faa and e5.taxid_info.tsv available in the writable destination. The selected lineage can be a name or numeric ID. Read the created database or lookup to count records when FASTA sequences are wrapped.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "housekeeping"
                  },
                  {
                    "ref": {
                      "input": "taxids"
                    },
                    "value": "2"
                  }
                ]
              },
              {
                "key": "by-name",
                "doc": "Select by name using the same pre-existing source files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "housekeeping"
                  },
                  {
                    "ref": {
                      "input": "taxa"
                    },
                    "value": "Bacteria"
                  }
                ]
              },
              {
                "key": "local-sources",
                "doc": "Accept resource prompts. For offline use, both input files must already exist and be readable in the database directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "diamond"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "housekeeping"
                  },
                  {
                    "ref": {
                      "input": "taxids"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "allyes"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-diamond",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dbname"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "diamond"
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "taxids"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "taxids"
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
                                "input": "taxa"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "taxa"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "mmseqs",
            "label": "Build a MMseqs search database",
            "doc": "Before starting, make e5.proteomes.faa and e5.taxid_info.tsv available in the writable destination. The selected lineage can be a name or numeric ID. Read the created database or lookup to count records when FASTA sequences are wrapped.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "data_dir"
              },
              {
                "input": "mode"
              },
              {
                "input": "dbname"
              },
              {
                "input": "taxa"
              },
              {
                "input": "skip_mmseqs_index"
              },
              {
                "input": "allyes"
              }
            ],
            "common": [
              {
                "input": "data_dir"
              },
              {
                "input": "mode"
              },
              {
                "input": "dbname"
              },
              {
                "input": "taxa"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Before starting, make e5.proteomes.faa and e5.taxid_info.tsv available in the writable destination. The selected lineage can be a name or numeric ID. Read the created database or lookup to count records when FASTA sequences are wrapped.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "mmseqs"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "housekeeping"
                  },
                  {
                    "ref": {
                      "input": "taxa"
                    },
                    "value": "Bacteria"
                  }
                ]
              },
              {
                "key": "skip-index",
                "doc": "Build the searchable database without the optional prebuilt search index.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "mmseqs"
                  },
                  {
                    "ref": {
                      "input": "dbname"
                    },
                    "value": "housekeeping"
                  },
                  {
                    "ref": {
                      "input": "taxa"
                    },
                    "value": "Bacteria"
                  },
                  {
                    "ref": {
                      "input": "skip_mmseqs_index"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mmseqs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "data_dir"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dbname"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "mode"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "mmseqs"
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "taxids"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "taxids"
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
                                "input": "taxa"
                              }
                            },
                            {
                              "op": "ne",
                              "ref": {
                                "input": "taxa"
                              },
                              "value": ""
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "database"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Shows the selected reference paths and backend command. Invalid or conflicting lineage selectors can be diagnosed on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Shows counts, progress and requested database location. Total sequences selected counts wrapped sequence lines in this release. Check the actual database metadata or lookup for its record count.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "database",
            "label": "Database preparation directory",
            "doc": "Under the data directory, diamond writes NAME.dmnd. mmseqs writes NAME.mmseqs/NAME.mmseqs and companion files. The builder writes then removes NAME.faa. Verify the database record count against database metadata.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for create_dbs.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/create_dbs-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/create_dbs.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
      "id": "#hmm-mapper",
      "class": "CommandLineTool",
      "label": "Map sequences or profiles to an HMM search target",
      "doc": "Use this standalone program when the desired result is a hit table. Select a pressed profile database for sequence queries, or a sequence database for protein or profile queries. It also has service-based modes requiring additional resources and a functioning server.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "hmm_mapper.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "version",
          "label": "Native program version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the running program's own version and exit.\nValue: A switch with no following argument.\nIf omitted: Continue to the selected task.\nConditions: No sequence input is needed. This query is separate from the wrapper version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          },
          "taffish:nativeDefault": {
            "doc": "Continue to the selected task."
          }
        },
        {
          "id": "cpu",
          "label": "Available CPU cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Set the number of logical CPUs available to this command.\nValue: An integer count. Zero asks the program to use the available CPU count.\nIf omitted: The released program uses 1.\nConditions: For a server pool the total must be at least the server count times workers per server, and divisible by that product.\nExample: --cpu 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "mp_start_method",
          "label": "Worker process startup",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fork",
                "spawn",
                "forkserver"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--mp_start_method"
          },
          "doc": "Purpose: Choose how Python starts child processes.\nValue: spawn starts a fresh interpreter, fork inherits the parent's process state, and forkserver asks a separate process to fork children.\nIf omitted: The released program uses spawn.\nConditions: Availability depends on the operating system. The fixed Linux image uses Python multiprocessing.\nExample: --mp_start_method spawn",
          "taffish:cli": {
            "origin": "local",
            "long": "--mp_start_method"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses spawn."
          }
        },
        {
          "id": "input",
          "label": "Sequence or HMM query file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply queries for standalone HMM searching.\nValue: A readable protein FASTA, a coding-sequence FASTA with translate, or a model file with qtype=hmm.\nIf omitted: Standalone HMM mapping requires a query file.\nConditions: Choose a compatible database type and name the output prefix.\nExample: -i protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          },
          "taffish:nativeDefault": {
            "doc": "Standalone HMM mapping requires a query file."
          }
        },
        {
          "id": "translate",
          "label": "Translate HMM queries",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--translate"
          },
          "doc": "Purpose: Interpret sequence queries as coding DNA and translate them for HMM matching.\nValue: A switch with no following argument.\nIf omitted: Read sequence queries as protein.\nConditions: Intended for sequence queries. The program also uses the setting when the target is a plain FASTA file.\nExample: Enable --translate.",
          "taffish:cli": {
            "origin": "local",
            "long": "--translate"
          },
          "taffish:nativeDefault": {
            "doc": "Read sequence queries as protein."
          }
        },
        {
          "id": "trans_table",
          "label": "Genetic code",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--trans_table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the genetic code used when translating coding DNA.\nValue: Pass an NCBI translation-table identifier as one text argument, such as 11 for the bacterial, archaeal and plastid code.\nIf omitted: Each underlying translator uses its own default genetic code.\nConditions: Used by the selected search engine, gene predictor or sequence translator. It has no role for an already translated protein.\nExample: --trans_table 11",
          "taffish:cli": {
            "origin": "local",
            "long": "--trans_table"
          },
          "taffish:nativeDefault": {
            "doc": "Each underlying translator uses its own default genetic code."
          }
        },
        {
          "id": "data_dir",
          "label": "eggNOG data directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--data_dir",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Locate the annotation, taxonomy and selected search resources.\nValue: An existing readable directory with the files expected by this v2 release, including eggnog.db and taxonomy files when the task annotates.\nIf omitted: Use EGGNOG_DATA_DIR when set, otherwise the program's installation data directory. Production databases are supplied separately.\nConditions: The explicit directory takes precedence over EGGNOG_DATA_DIR and the program's installation data directory.\nExample: --data_dir eggnog-data",
          "taffish:cli": {
            "origin": "local",
            "long": "--data_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use EGGNOG_DATA_DIR when set, otherwise the program's installation data directory. Production databases are supplied separately."
          }
        },
        {
          "id": "db",
          "label": "HMM search target",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--database",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Locate the target for standalone profile or protein-sequence searching.\nValue: One argument. A named eggNOG HMM database such as bact, a local database path, or a client database:host:port specification selects the target.\nIf omitted: HMM searching requires an explicit target.\nConditions: For a custom HMM, retain the pressed files next to the model. A plain FASTA target is supported by disk-based seqdb search.\nExample: --database /opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm",
          "taffish:cli": {
            "origin": "local",
            "long": "--database",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "HMM searching requires an explicit target."
          }
        },
        {
          "id": "servers_list",
          "label": "HMM server address list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--servers_list",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the endpoints of already running HMM servers instead of selecting a single endpoint.\nValue: An existing text file with one host:port address per line.\nIf omitted: Use the selected database and any endpoint encoded in the database argument.\nConditions: Use the client-visible ID map for the same database and retain the database selection. Server reachability is a runtime prerequisite.\nExample: --servers_list servers.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--servers_list"
          },
          "taffish:nativeDefault": {
            "doc": "Use the selected database and any endpoint encoded in the database argument."
          }
        },
        {
          "id": "qtype",
          "label": "HMM query data type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hmm",
                "seq"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--qtype"
          },
          "doc": "Purpose: Tell the HMM search whether the input records are sequences or profile models.\nValue: seq reads sequences. hmm reads an HMM file as queries.\nIf omitted: The released program uses seq.\nConditions: Choose a compatible target: a profile query is normally searched against a sequence target.\nExample: --qtype seq",
          "taffish:cli": {
            "origin": "local",
            "long": "--qtype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses seq."
          }
        },
        {
          "id": "dbtype",
          "label": "HMM target data type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hmmdb",
                "seqdb"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--dbtype"
          },
          "doc": "Purpose: Tell the HMM program how its target database is stored.\nValue: hmmdb selects a profile database. seqdb selects a sequence database.\nIf omitted: The released program uses hmmdb.\nConditions: In-memory sequence targets require the release's .seqdb and .map companions. Pressed HMMs need their companion index files.\nExample: --dbtype hmmdb",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbtype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses hmmdb."
          }
        },
        {
          "id": "usemem",
          "label": "In-memory HMM service",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--usemem"
          },
          "doc": "Purpose: Load the HMM search database into memory using a local master and workers for this run.\nValue: A switch with no following argument.\nIf omitted: Use the disk-backed search route for a local database.\nConditions: Requires an appropriate database, available memory and local port pairs. Annotation database memory loading is controlled by dbmem.\nExample: Enable --usemem.",
          "taffish:cli": {
            "origin": "local",
            "long": "--usemem"
          },
          "taffish:nativeDefault": {
            "doc": "Use the disk-backed search route for a local database."
          }
        },
        {
          "id": "port",
          "label": "First HMM client port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the starting client port for the local HMM server pool.\nValue: An available TCP port number. The next adjacent port is used by a worker.\nIf omitted: The released program uses 51700.\nConditions: Keep the client and worker ports available. The remote or disk-only route uses different connection rules.\nExample: --port 51840",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 51700."
          }
        },
        {
          "id": "end_port",
          "label": "End of HMM port range",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--end_port"
          },
          "doc": "Purpose: Bound the search for available local HMM server port pairs.\nValue: An upper port bound, greater than the first port. The implementation tries client ports below the bound in steps of two.\nIf omitted: The released program uses 53200.\nConditions: Allow space for client/worker pairs and any retry.\nExample: --end_port 51848",
          "taffish:cli": {
            "origin": "local",
            "long": "--end_port"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 53200."
          }
        },
        {
          "id": "num_servers",
          "label": "Number of HMM servers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--num_servers"
          },
          "doc": "Purpose: Start this many local HMM masters.\nValue: A positive integer count.\nIf omitted: The released program uses 1.\nConditions: Reserve a client/worker port pair per master. The CPU budget must accommodate and divide evenly among the workers.\nExample: --num_servers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_servers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "num_workers",
          "label": "Workers per HMM server",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--num_workers"
          },
          "doc": "Purpose: Start this many workers for each local HMM master.\nValue: A positive integer count per master.\nIf omitted: The released program uses 1.\nConditions: The total worker count is num_servers multiplied by num_workers.\nExample: --num_workers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_workers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "timeout_load_server",
          "label": "Server-load attempts",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--timeout_load_server"
          },
          "doc": "Purpose: Limit readiness attempts on a port during HMM server startup.\nValue: An integer attempt count. The implementation waits progressively longer between checks.\nIf omitted: The released program uses 10.\nConditions: Elapsed wall time also depends on database loading and retries on other ports.\nExample: --timeout_load_server 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--timeout_load_server"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 10."
          }
        },
        {
          "id": "maxhits",
          "label": "HMM hits per query",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--hmm_maxhits"
          },
          "doc": "Purpose: Limit the number of HMM hits reported for each query.\nValue: An integer hit count. Zero requests all hits.\nIf omitted: The released program uses 1.\nConditions: Used by HMM search.\nExample: --hmm_maxhits 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_maxhits"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "report_no_hits",
          "label": "Include queries without HMM matches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--report_no_hits"
          },
          "doc": "Purpose: Keep records for queries with no reported HMM matches in the HMM hit report.\nValue: A switch with no following argument.\nIf omitted: Omit no-hit entries from the HMM hit report.\nConditions: Relevant to HMM output and distinct from cache misses.\nExample: Enable --report_no_hits.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_no_hits"
          },
          "taffish:nativeDefault": {
            "doc": "Omit no-hit entries from the HMM hit report."
          }
        },
        {
          "id": "maxseqlen",
          "label": "HMM query length ceiling",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--hmm_maxseqlen"
          },
          "doc": "Purpose: Skip query sequences exceeding the selected length during HMM mapping.\nValue: An integer maximum sequence length in residues for a protein input.\nIf omitted: The released program uses 5000.\nConditions: Queries exceeding this limit may be absent from the results.\nExample: --hmm_maxseqlen 5000",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_maxseqlen"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 5000."
          }
        },
        {
          "id": "evalue",
          "label": "Maximum search E-value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--hmm_evalue"
          },
          "doc": "Purpose: Retain search matches at or below this expectation value.\nValue: A nonnegative floating-point expectation value.\nIf omitted: Use the HMM backend's native threshold without an explicit cutoff.\nConditions: Standalone HMM filtering uses --hmm_evalue.\nExample: --hmm_evalue 0.001",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_evalue"
          },
          "taffish:nativeDefault": {
            "doc": "Use the HMM backend's native threshold without an explicit cutoff."
          }
        },
        {
          "id": "score",
          "label": "Minimum search score",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--hmm_score"
          },
          "doc": "Purpose: Exclude hits scoring below this alignment threshold.\nValue: A numeric bit-score threshold.\nIf omitted: No explicit search-score cutoff is supplied.\nConditions: Standalone HMM bit-score filtering uses --hmm_score.\nExample: --hmm_score 40.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_score"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit search-score cutoff is supplied."
          }
        },
        {
          "id": "qcov",
          "label": "Minimum HMM query coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--hmm_qcov"
          },
          "doc": "Purpose: Filter HMM matches on the fraction of the query covered.\nValue: A fraction between 0 and 1.\nIf omitted: No explicit minimum HMM query coverage is passed.\nConditions: This standalone HMM option uses a fraction. DIAMOND and MMseqs field query_cover uses percent.\nExample: --hmm_qcov 0.7",
          "taffish:cli": {
            "origin": "local",
            "long": "--hmm_qcov"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit minimum HMM query coverage is passed."
          }
        },
        {
          "id": "Z",
          "label": "Assumed search database size",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--Z"
          },
          "doc": "Purpose: Set the effective database size that HMMER uses for E-value estimates.\nValue: Positive numeric sequence count.\nIf omitted: The released program uses 40000000.\nConditions: Use a consistent effective size when comparing E-values across runs.\nExample: --Z 40000000.0",
          "taffish:cli": {
            "origin": "local",
            "long": "--Z"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 40000000."
          }
        },
        {
          "id": "cut_ga",
          "label": "Model gathering thresholds",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--cut_ga"
          },
          "doc": "Purpose: Apply curated gathering thresholds encoded by the HMM models.\nValue: A switch with no following argument.\nIf omitted: Use the applicable ordinary reporting thresholds.\nConditions: The selected models must supply GA thresholds.\nExample: Enable --cut_ga.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cut_ga"
          },
          "taffish:nativeDefault": {
            "doc": "Use the applicable ordinary reporting thresholds."
          }
        },
        {
          "id": "clean_overlaps",
          "label": "HMM overlap filtering",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--clean_overlaps",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Resolve reported overlapping domain hits by their E-values.\nValue: none disables cleaning. all and clans apply to scanning a profile database, and hmmsearch_all and hmmsearch_clans apply when the profiles are queries. Clan-aware modes use Pfam clan relationships.\nIf omitted: No explicit overlap cleanup is requested.\nConditions: Match the method to query/target orientation. Clan filtering applies to Pfam data.\nExample: --clean_overlaps none",
          "taffish:cli": {
            "origin": "local",
            "long": "--clean_overlaps"
          },
          "taffish:nativeDefault": {
            "doc": "No explicit overlap cleanup is requested."
          }
        },
        {
          "id": "output",
          "label": "Project output prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Give output files a common project name.\nValue: A text basename used before .emapper.* in the output directory.\nIf omitted: Sequence-search modes and standalone HMM searches require a prefix. Give an explicit prefix for the other described analysis tasks.\nConditions: Use a distinct prefix per job. Reusing a populated prefix may require resume or override.\nExample: --output example",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          },
          "taffish:nativeDefault": {
            "doc": "Sequence-search modes and standalone HMM searches require a prefix. Give an explicit prefix for the other described analysis tasks."
          }
        },
        {
          "id": "output_dir",
          "label": "Final output directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--output_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the directory that receives the project's result files.\nValue: An existing writable directory path in the execution environment.\nIf omitted: Use the directory in which the program starts.\nConditions: The parser requires a directory that already exists. The runner collects only the documented work-directory patterns.\nExample: --output_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use the directory in which the program starts."
          }
        },
        {
          "id": "scratch_dir",
          "label": "Scratch directory for results",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--scratch_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write intermediate results on scratch storage and move completed products to the final directory.\nValue: An existing writable scratch directory path.\nIf omitted: Build results in the final output directory.\nConditions: Use a scratch location distinct from the final destination. Preserve sufficient storage and inspect files if a run stops early.\nExample: --scratch_dir scratch",
          "taffish:cli": {
            "origin": "local",
            "long": "--scratch_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Build results in the final output directory."
          }
        },
        {
          "id": "resume",
          "label": "Resume existing results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--resume"
          },
          "doc": "Purpose: Keep recognized outputs and resume processing from previously written results.\nValue: A switch with no following argument.\nIf omitted: A fresh run normally stops at conflicting outputs.\nConditions: Supply the same project prefix, directory, compatible inputs and settings as the earlier run.\nExample: Enable --resume.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
          },
          "taffish:nativeDefault": {
            "doc": "A fresh run normally stops at conflicting outputs."
          }
        },
        {
          "id": "override",
          "label": "Replace existing results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--override"
          },
          "doc": "Purpose: Allow the program to replace earlier outputs for this project.\nValue: A switch with no following argument.\nIf omitted: Existing outputs normally cause a conflict unless the run is resumed.\nConditions: Use a destination where these project files may be replaced.\nExample: Enable --override.",
          "taffish:cli": {
            "origin": "local",
            "long": "--override"
          },
          "taffish:nativeDefault": {
            "doc": "Existing outputs normally cause a conflict unless the run is resumed."
          }
        },
        {
          "id": "temp_dir",
          "label": "Directory for temporary files",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 33,
            "prefix": "--temp_dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place backend temporary files in the selected directory.\nValue: An existing writable path in the execution environment.\nIf omitted: Use the process's starting directory.\nConditions: Provide enough temporary space for the chosen database and search.\nExample: --temp_dir .",
          "taffish:cli": {
            "origin": "local",
            "long": "--temp_dir"
          },
          "taffish:nativeDefault": {
            "doc": "Use the process's starting directory."
          }
        },
        {
          "id": "no_file_comments",
          "label": "Suppress optional file comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--no_file_comments"
          },
          "doc": "Purpose: Remove optional invocation and statistics lines from the output reports.\nValue: A switch with no following argument.\nIf omitted: Include the usual run information and statistics.\nConditions: Inspect the standalone HMM report for its columns and any retained header.\nExample: Enable --no_file_comments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_file_comments"
          },
          "taffish:nativeDefault": {
            "doc": "Include the usual run information and statistics."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reports the HMM search, progress and status. Read the tab-separated .emapper.hmm_hits for individual matches.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "files_hmm_hits",
          "label": "Standalone HMM matches",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read the tab-separated query, hit, E-value, score, length, HMM and sequence coordinates, and fractional query coverage. The orientation depends on whether the query is a sequence or a profile.",
          "outputBinding": {
            "glob": [
              "*.emapper.hmm_hits",
              "*/*.emapper.hmm_hits"
            ]
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Missing arguments and search or server errors can appear here. A local in-memory job reached the test time limit before producing a hit table.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reports the HMM search, progress and status. Read the tab-separated .emapper.hmm_hits for individual matches."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Missing arguments and search or server errors can appear here. A local in-memory job reached the test time limit before producing a hit table."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Files outside the CWL working directory and one immediate subdirectory require separate retrieval. Failed or interrupted runs may leave intermediate directories or incomplete files."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          },
          {
            "key": "section-2",
            "label": "Execution Options",
            "inputs": [
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              }
            ]
          },
          {
            "key": "section-3",
            "label": "Input Data Options",
            "inputs": [
              {
                "input": "input"
              },
              {
                "input": "translate"
              },
              {
                "input": "trans_table"
              },
              {
                "input": "data_dir"
              }
            ]
          },
          {
            "key": "section-4",
            "label": "HMMER Search Options",
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "usemem"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "report_no_hits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "evalue"
              },
              {
                "input": "score"
              },
              {
                "input": "qcov"
              },
              {
                "input": "Z"
              },
              {
                "input": "cut_ga"
              },
              {
                "input": "clean_overlaps"
              }
            ]
          },
          {
            "key": "section-5",
            "label": "Output options",
            "inputs": [
              {
                "input": "output"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "no_file_comments"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-version-stdout",
              "query-version-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequences",
            "label": "Map protein sequences to a profile database",
            "doc": "Provide a protein FASTA and a pressed HMM database with its companion files. The example uses the small database explicitly supplied by this release.",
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
                "input": "db"
              },
              {
                "input": "output"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "qcov"
              },
              {
                "input": "score"
              },
              {
                "input": "evalue"
              },
              {
                "input": "Z"
              },
              {
                "input": "translate"
              },
              {
                "input": "trans_table"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "usemem"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "report_no_hits"
              },
              {
                "input": "cut_ga"
              },
              {
                "input": "clean_overlaps"
              },
              {
                "input": "data_dir"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "db"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a protein FASTA and a pressed HMM database with its companion files. The example uses the small database explicitly supplied by this release.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  }
                ]
              },
              {
                "key": "limits",
                "doc": "Limit the hit table to the best match per query and specify the allowed length.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "maxhits"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "maxseqlen"
                    },
                    "value": 5000
                  },
                  {
                    "ref": {
                      "input": "qcov"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "score"
                    },
                    "value": 40.0
                  },
                  {
                    "ref": {
                      "input": "evalue"
                    },
                    "value": 0.001
                  },
                  {
                    "ref": {
                      "input": "Z"
                    },
                    "value": 40000000
                  }
                ]
              },
              {
                "key": "translate",
                "doc": "Translate a coding-sequence query using bacterial table 11.",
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
                      "location": "coding.fna"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "trans_table"
                    },
                    "value": "11"
                  }
                ]
              },
              {
                "key": "disk-settings",
                "doc": "Use one worker and the existing working directory, and omit optional comments.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "mp_start_method"
                    },
                    "value": "spawn"
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "temp_dir"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "no_file_comments"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "gathering-cutoffs",
                "doc": "Use a prepared Pfam HMM with gathering thresholds. Keep its HMM and companions visible under the supplied relative path.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "eggnog-data/pfam/Pfam-A.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "data_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "eggnog-data"
                    }
                  },
                  {
                    "ref": {
                      "input": "cut_ga"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "clean_overlaps"
                    },
                    "value": "clans"
                  },
                  {
                    "ref": {
                      "input": "report_no_hits"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "overwrite",
                "doc": "Use a disposable project directory in which an existing HMM hit report may be replaced.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "override"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Resume a compatible prior HMM hit table for the same project prefix.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "scratch",
                "doc": "Write to a separate existing scratch directory before moving the result to the final output directory.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "scratch_dir"
                    },
                    "value": "scratch"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequences",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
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
                              "input": "qtype"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "qtype"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "qtype"
                              },
                              "value": "seq"
                            }
                          ]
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
                              "input": "dbtype"
                            }
                          }
                        },
                        {
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "dbtype"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "dbtype"
                              },
                              "value": "hmmdb"
                            }
                          ]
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
                              "input": "usemem"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "usemem"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "servers_list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hmm-hits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "sequence-target",
            "label": "Search a local sequence target",
            "doc": "Use a plain protein FASTA as the disk-backed target with dbtype=seqdb. Supply its accessible path within the job.",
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
                "input": "db"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "qtype"
              },
              {
                "input": "output"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "score"
              },
              {
                "input": "qcov"
              },
              {
                "input": "evalue"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "Z"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "db"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "qtype"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a plain protein FASTA as the disk-backed target with dbtype=seqdb. Supply its accessible path within the job.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "reference.fa"
                  },
                  {
                    "ref": {
                      "input": "dbtype"
                    },
                    "value": "seqdb"
                  },
                  {
                    "ref": {
                      "input": "qtype"
                    },
                    "value": "seq"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequence-target",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "dbtype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "dbtype"
                          },
                          "value": "seqdb"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "qtype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "qtype"
                          },
                          "value": "seq"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hmm-hits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "profile-query",
            "label": "Search a sequence target with an HMM query",
            "doc": "Provide the HMM model file as the query. Read the profile name in the first column and the matched sequence ID in the second.",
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
                "input": "db"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "output"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "score"
              },
              {
                "input": "qcov"
              },
              {
                "input": "evalue"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "Z"
              },
              {
                "input": "clean_overlaps"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "db"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide the HMM model file as the query. Read the profile name in the first column and the matched sequence ID in the second.",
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
                      "location": "bact.hmm"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "reference.fa"
                  },
                  {
                    "ref": {
                      "input": "qtype"
                    },
                    "value": "hmm"
                  },
                  {
                    "ref": {
                      "input": "dbtype"
                    },
                    "value": "seqdb"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-profile-query",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "qtype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "qtype"
                          },
                          "value": "hmm"
                        }
                      ]
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "dbtype"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "dbtype"
                          },
                          "value": "seqdb"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hmm-hits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "in-memory",
            "label": "Request an in-memory HMM search",
            "doc": "Use a local pressed database with its mapping file and free local ports. In the isolated release test startup was observed but did not yield a hit table within 70 seconds.",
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
                "input": "db"
              },
              {
                "input": "output"
              },
              {
                "input": "usemem"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "report_no_hits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "Z"
              },
              {
                "input": "cut_ga"
              },
              {
                "input": "clean_overlaps"
              },
              {
                "input": "data_dir"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "db"
              },
              {
                "input": "output"
              },
              {
                "input": "usemem"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a local pressed database with its mapping file and free local ports. In the isolated release test startup was observed but did not yield a hit table within 70 seconds.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "usemem"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "port-pool",
                "doc": "Start one master with one worker using the specified port range. Completion requires successful service readiness.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "usemem"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 51840
                  },
                  {
                    "ref": {
                      "input": "end_port"
                    },
                    "value": 51848
                  },
                  {
                    "ref": {
                      "input": "num_servers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "num_workers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "timeout_load_server"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-in-memory",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "usemem"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "usemem"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hmm-hits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "service-client",
            "label": "Search using an existing HMM service",
            "doc": "Supply a working service list and a matching client-visible model ID map. The client database token names the database and endpoint. The offline startup test did not demonstrate a successful service round trip.",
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
                "input": "db"
              },
              {
                "input": "output"
              },
              {
                "input": "servers_list"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "scratch_dir"
              },
              {
                "input": "temp_dir"
              },
              {
                "input": "resume"
              },
              {
                "input": "override"
              },
              {
                "input": "no_file_comments"
              },
              {
                "input": "qtype"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "maxhits"
              },
              {
                "input": "maxseqlen"
              },
              {
                "input": "data_dir"
              }
            ],
            "common": [
              {
                "input": "input"
              },
              {
                "input": "db"
              },
              {
                "input": "output"
              },
              {
                "input": "servers_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a working service list and a matching client-visible model ID map. The client database token names the database and endpoint. The offline startup test did not demonstrate a successful service round trip.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm:localhost:51840"
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "example"
                  },
                  {
                    "ref": {
                      "input": "servers_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "servers.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-service-client",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "input"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "db"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "servers_list"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "hmm-hits"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Reports the HMM search, progress and status. Read the tab-separated .emapper.hmm_hits for individual matches.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing arguments and search or server errors can appear here. A local in-memory job reached the test time limit before producing a hit table.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "hmm-hits",
            "label": "Standalone HMM matches",
            "doc": "Read the tab-separated query, hit, E-value, score, length, HMM and sequence coordinates, and fractional query coverage. The orientation depends on whether the query is a sequence or a profile.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for hmm_mapper.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py"
            ]
          },
          {
            "key": "query-version-stdout",
            "label": "Native version",
            "doc": "Read this helper's own version, 1.0, on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py"
            ]
          },
          {
            "key": "query-version-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_mapper-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_mapper.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
      "id": "#hmm-server",
      "class": "CommandLineTool",
      "label": "Start a local HMM search service",
      "doc": "Start a long-running master and its local workers on available port pairs for one prepared database. Run a client separately after verifying readiness. Stop the service through the process supervisor. The isolated test observed startup but did not obtain a usable address list within its time limit.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "hmm_server.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "version",
          "label": "Native program version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the running program's own version and exit.\nValue: A switch with no following argument.\nIf omitted: Continue to the selected task.\nConditions: No sequence input is needed. This query is separate from the wrapper version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          },
          "taffish:nativeDefault": {
            "doc": "Continue to the selected task."
          }
        },
        {
          "id": "cpu",
          "label": "Available CPU cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Set the number of logical CPUs available to this command.\nValue: An integer count. Zero asks the program to use the available CPU count.\nIf omitted: The released program uses 1.\nConditions: For a server pool the total must be at least the server count times workers per server, and divisible by that product.\nExample: --cpu 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "mp_start_method",
          "label": "Worker process startup",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fork",
                "spawn",
                "forkserver"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--mp_start_method"
          },
          "doc": "Purpose: Choose how Python starts child processes.\nValue: spawn starts a fresh interpreter, fork inherits the parent's process state, and forkserver asks a separate process to fork children.\nIf omitted: The released program uses spawn.\nConditions: Availability depends on the operating system. The fixed Linux image uses Python multiprocessing.\nExample: --mp_start_method spawn",
          "taffish:cli": {
            "origin": "local",
            "long": "--mp_start_method"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses spawn."
          }
        },
        {
          "id": "db",
          "label": "Profile or sequence database to serve",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--database",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load the selected HMM or sequence database into a local HMM service.\nValue: One accessible database path with its companion files.\nIf omitted: The server parser requires an explicit database.\nConditions: Provide the pressed HMM files and an ID map or a prepared .seqdb/.map pair for sequence data. Startup and usable client readiness are separate checks.\nExample: --database /opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm",
          "taffish:cli": {
            "origin": "local",
            "long": "--database",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The server parser requires an explicit database."
          }
        },
        {
          "id": "dbtype",
          "label": "HMM target data type",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "hmmdb",
                "seqdb"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--dbtype"
          },
          "doc": "Purpose: Tell the HMM program how its target database is stored.\nValue: hmmdb selects a profile database. seqdb selects a sequence database.\nIf omitted: The released program uses hmmdb.\nConditions: In-memory sequence targets require the release's .seqdb and .map companions. Pressed HMMs need their companion index files.\nExample: --dbtype hmmdb",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbtype"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses hmmdb."
          }
        },
        {
          "id": "port",
          "label": "First HMM client port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the starting client port for the local HMM server pool.\nValue: An available TCP port number. The next adjacent port is used by a worker.\nIf omitted: The released program uses 51700.\nConditions: Keep the client and worker ports available. The remote or disk-only route uses different connection rules.\nExample: --port 51840",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 51700."
          }
        },
        {
          "id": "end_port",
          "label": "End of HMM port range",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--end_port"
          },
          "doc": "Purpose: Bound the search for available local HMM server port pairs.\nValue: An upper port bound, greater than the first port. The implementation tries client ports below the bound in steps of two.\nIf omitted: The released program uses 53200.\nConditions: Allow space for client/worker pairs and any retry.\nExample: --end_port 51848",
          "taffish:cli": {
            "origin": "local",
            "long": "--end_port"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 53200."
          }
        },
        {
          "id": "wport",
          "label": "Advertised worker-port option",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--wport"
          },
          "doc": "Purpose: Supply the worker-port option accepted by the server parser.\nValue: An integer TCP port number.\nIf omitted: The parser default is 53001. The server still derives its actual worker port from the client port.\nConditions: In release 2.1.15 the parsed value is not forwarded to server creation. The created worker uses the chosen client port plus one.\nExample: --wport 51971",
          "taffish:cli": {
            "origin": "local",
            "long": "--wport",
            "short": "-w"
          },
          "taffish:nativeDefault": {
            "doc": "The parser default is 53001. The server still derives its actual worker port from the client port."
          }
        },
        {
          "id": "num_servers",
          "label": "Number of HMM servers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--num_servers"
          },
          "doc": "Purpose: Start this many local HMM masters.\nValue: A positive integer count.\nIf omitted: The released program uses 1.\nConditions: Reserve a client/worker port pair per master. The CPU budget must accommodate and divide evenly among the workers.\nExample: --num_servers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_servers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "num_workers",
          "label": "Workers per HMM server",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--num_workers"
          },
          "doc": "Purpose: Start this many workers for each local HMM master.\nValue: A positive integer count per master.\nIf omitted: The released program uses 1.\nConditions: The total worker count is num_servers multiplied by num_workers.\nExample: --num_workers 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--num_workers"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 1."
          }
        },
        {
          "id": "output_servers_list",
          "label": "New server-list file",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--output_servers_list",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: After readiness, write one client address per line for use by the mapper.\nValue: A new path in a writable location.\nIf omitted: The server prints its status without writing an address list.\nConditions: An existing file is rejected. A startup failure can leave the list absent.\nExample: --output_servers_list servers.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_servers_list",
            "short": "-o"
          },
          "taffish:nativeDefault": {
            "doc": "The server prints its status without writing an address list."
          }
        },
        {
          "id": "timeout_load_server",
          "label": "Server-load attempts",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--timeout_load_server"
          },
          "doc": "Purpose: Limit readiness attempts on a port during HMM server startup.\nValue: An integer attempt count. The implementation waits progressively longer between checks.\nIf omitted: The released program uses 10.\nConditions: Elapsed wall time also depends on database loading and retries on other ports.\nExample: --timeout_load_server 3",
          "taffish:cli": {
            "origin": "local",
            "long": "--timeout_load_server"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 10."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: The release prints the chosen port pair and startup progress. A normal service remains running after readiness.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Reports CPUs per worker, option conflicts and startup diagnostics. Check actual service and client results in addition to the readiness text.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: The release prints the chosen port pair and startup progress. A normal service remains running after readiness."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Reports CPUs per worker, option conflicts and startup diagnostics. Check actual service and client results in addition to the readiness text."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Process lifetime, a working connection and arbitrary address-list paths cannot be collected from the declared output streams."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          },
          {
            "key": "section-2",
            "label": "Execution Options",
            "inputs": [
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              }
            ]
          },
          {
            "key": "section-3",
            "label": "HMM Server Options",
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "wport"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "output_servers_list"
              },
              {
                "input": "timeout_load_server"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-version-stdout",
              "query-version-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "start",
            "label": "Serve a local pressed HMM database",
            "doc": "Use a prepared target, an adequate CPU budget and an available port pair. Run under a supervisor. Read an optional new endpoint file only after startup succeeds.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "db"
              },
              {
                "input": "cpu"
              },
              {
                "input": "port"
              },
              {
                "input": "end_port"
              },
              {
                "input": "wport"
              },
              {
                "input": "num_servers"
              },
              {
                "input": "num_workers"
              },
              {
                "input": "timeout_load_server"
              },
              {
                "input": "output_servers_list"
              },
              {
                "input": "dbtype"
              },
              {
                "input": "mp_start_method"
              }
            ],
            "common": [
              {
                "input": "db"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a prepared target, an adequate CPU budget and an available port pair. Run under a supervisor. Read an optional new endpoint file only after startup succeeds.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  }
                ]
              },
              {
                "key": "port-pair",
                "doc": "Request one local master and worker. The release uses the client port plus one for the worker even when wport differs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "db"
                    },
                    "value": "/opt/eggnog-mapper/test-fixtures/hmmer_custom_dbs/bact.hmm"
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 51840
                  },
                  {
                    "ref": {
                      "input": "end_port"
                    },
                    "value": 51848
                  },
                  {
                    "ref": {
                      "input": "wport"
                    },
                    "value": 51971
                  },
                  {
                    "ref": {
                      "input": "num_servers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "num_workers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "timeout_load_server"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "output_servers_list"
                    },
                    "value": "servers.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-start",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "db"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service",
              "address-list"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The release prints the chosen port pair and startup progress. A normal service remains running after readiness.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Reports CPUs per worker, option conflicts and startup diagnostics. Check actual service and client results in addition to the readiness text.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "service",
            "label": "Running local process",
            "doc": "The live service or worker is a process side effect. Startup output alone cannot establish that a client can use it. The runner waits until the process exits.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "address-list",
            "label": "Optional endpoint list",
            "doc": "Written at the requested new path after readiness, one host:port per line. The bounded isolated startup test produced no list.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output_servers_list"
              }
            }
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for hmm_server.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py"
            ]
          },
          {
            "key": "query-version-stdout",
            "label": "Native version",
            "doc": "Read this helper's own version, 1.0, on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py"
            ]
          },
          {
            "key": "query-version-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_server-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_server.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
      "id": "#hmm-worker",
      "class": "CommandLineTool",
      "label": "Attach an additional worker to a local HMM master",
      "doc": "Attach a long-running worker to an already running local master using its worker port. The release prints the requested hostname but starts its child with localhost. Stop it through the process supervisor when no longer needed.",
      "baseCommand": [
        "taf-eggnog-mapper",
        "hmm_worker.py"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Native usage",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print this program's own command-line help and exit.\nValue: A switch with no following argument.\nIf omitted: Run the selected task or diagnose missing arguments.\nConditions: No input dataset or database is required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected task or diagnose missing arguments."
          }
        },
        {
          "id": "version",
          "label": "Native program version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the running program's own version and exit.\nValue: A switch with no following argument.\nIf omitted: Continue to the selected task.\nConditions: No sequence input is needed. This query is separate from the wrapper version.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version"
          },
          "taffish:nativeDefault": {
            "doc": "Continue to the selected task."
          }
        },
        {
          "id": "cpu",
          "label": "Worker CPU cores",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--cpu"
          },
          "doc": "Purpose: Allocate CPU cores to this additional worker.\nValue: An integer count. Zero uses the available logical CPU count.\nIf omitted: The released program uses 2.\nConditions: The underlying worker process connects to a local master.\nExample: --cpu 1",
          "taffish:cli": {
            "origin": "local",
            "long": "--cpu"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 2."
          }
        },
        {
          "id": "mp_start_method",
          "label": "Worker process startup",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fork",
                "spawn",
                "forkserver"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--mp_start_method"
          },
          "doc": "Purpose: Choose how Python starts child processes.\nValue: spawn starts a fresh interpreter, fork inherits the parent's process state, and forkserver asks a separate process to fork children.\nIf omitted: The released program uses spawn.\nConditions: Availability depends on the operating system. The fixed Linux image uses Python multiprocessing.\nExample: --mp_start_method spawn",
          "taffish:cli": {
            "origin": "local",
            "long": "--mp_start_method"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses spawn."
          }
        },
        {
          "id": "host",
          "label": "Reported master hostname",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the master name printed by the worker launcher.\nValue: One hostname or IP address.\nIf omitted: The launcher prints None as master. Its child still attempts localhost.\nConditions: This release passes the port and CPU count to load_worker. The child command connects to localhost even when a different host was supplied.\nExample: --host localhost",
          "taffish:cli": {
            "origin": "local",
            "long": "--host",
            "short": "-@"
          },
          "taffish:nativeDefault": {
            "doc": "The launcher prints None as master. Its child still attempts localhost."
          }
        },
        {
          "id": "port",
          "label": "Master's worker port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--port"
          },
          "doc": "Purpose: Point the local worker at the worker port of a running master.\nValue: One TCP port. For the tested server configuration, the first client port 51840 leads to worker port 51841.\nIf omitted: The released program uses 51700.\nConditions: Use a reachable local master. The printed ready line only shows that the launcher saw a live Python process.\nExample: --port 51841",
          "taffish:cli": {
            "origin": "local",
            "long": "--port",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The released program uses 51700."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reports the program version, printed master name, port and a readiness message. That message alone does not demonstrate a successful master connection.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Inspect startup diagnostics if present. A worker invoked without a master was still waiting at the independent test timeout.",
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
          "role": "mixed",
          "doc": "An explicit help or supported version query prints information on stdout, not analysis products. Outside these queries: Reports the program version, printed master name, port and a readiness message. That message alone does not demonstrate a successful master connection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The archived informational queries left stderr empty. Outside these queries: Inspect startup diagnostics if present. A worker invoked without a master was still waiting at the independent test timeout."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Process lifetime, a working connection and arbitrary address-list paths cannot be collected from the declared output streams."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "The released native help was executed on Linux ARM64. Mode-specific outcomes, limits, files and expected failures are recorded separately."
          ],
          "evidence": "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/result.json"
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
            "key": "section-1",
            "label": "General options",
            "inputs": [
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          },
          {
            "key": "section-2",
            "label": "Execution Options",
            "inputs": [
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              }
            ]
          },
          {
            "key": "section-3",
            "label": "HMM Master Server Options",
            "inputs": [
              {
                "input": "host"
              },
              {
                "input": "port"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native program help",
            "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                "doc": "Read this program's help on stdout. Leave data inputs empty.",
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-help-stdout",
              "query-help-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "version",
            "label": "Read native version",
            "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Read this helper's own version, 1.0, on stdout.",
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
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
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "query-version-stdout",
              "query-version-stderr"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "attach",
            "label": "Attach a worker on the master's host",
            "doc": "A compatible HMM master must already be running on this host. Supply its worker port. Verify an actual client query separately because the launcher's ready text checks only a Python process.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "host"
              },
              {
                "input": "port"
              },
              {
                "input": "cpu"
              },
              {
                "input": "mp_start_method"
              }
            ],
            "common": [
              {
                "input": "host"
              },
              {
                "input": "port"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A compatible HMM master must already be running on this host. Supply its worker port. Verify an actual client query separately because the launcher's ready text checks only a Python process.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "host"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 51841
                  }
                ]
              },
              {
                "key": "fixed-budget",
                "doc": "Assign one CPU to this added worker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "host"
                    },
                    "value": "localhost"
                  },
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 51841
                  },
                  {
                    "ref": {
                      "input": "cpu"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "mp_start_method"
                    },
                    "value": "spawn"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-attach",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "host"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "port"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
                  "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "service"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Reports the program version, printed master name, port and a readiness message. That message alone does not demonstrate a successful master connection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect startup diagnostics if present. A worker invoked without a master was still waiting at the independent test timeout.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "service",
            "label": "Running local process",
            "doc": "The live service or worker is a process side effect. Startup output alone cannot establish that a client can use it. The runner waits until the process exits.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/parser-02/actions.json",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "query-help-stdout",
            "label": "Command help",
            "doc": "Read the usage and option descriptions for hmm_worker.py on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py"
            ]
          },
          {
            "key": "query-help-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-help/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py"
            ]
          },
          {
            "key": "query-version-stdout",
            "label": "Native version",
            "doc": "Read this helper's own version, 1.0, on stdout. A CWL run captures this stream as capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py"
            ]
          },
          {
            "key": "query-version-stderr",
            "label": "Query diagnostics",
            "doc": "This is the diagnostic stream, not an analysis result. It may be empty. A CWL run captures this stream as capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-version/stdout",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/runtime-02/hmm_worker-version/stderr",
              "../../../../../../logs/bio/tools/eggnog-mapper/2.1.15-r1/rev-1/source/upstream/hmm_worker.py"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "All explicit released CLI actions and the automatic help switch are bound. Resource compatibility, file contents, writable/mounted directories, complex server/CPU relations and environment-specific prerequisites require a separate check. Examples cover the named tasks."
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
