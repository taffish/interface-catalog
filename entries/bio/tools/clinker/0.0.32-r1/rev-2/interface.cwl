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
  "taffish:entryBasis": "The fixed package exposes wrapper help, package version, compilation and one upstream console script, clinker. Installed wheel metadata and the actual argument parser establish ownership. The interpreter and Python libraries are dependencies. Explicitly select clinker before filenames. A first positional file after the wrapper delimiter is sent to the container as its executable.",
  "taffish:app": {
    "repository": "https://github.com/taffish/clinker",
    "name": "clinker",
    "version": "0.0.32-r1",
    "command": "taf-clinker"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a clinker task",
      "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h.",
      "baseCommand": [
        "taf-clinker",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h.",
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
          "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Package diagnostics appear on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Observed release queries, compiled argv or the original files from isolated toy-data jobs, as identified by the cited receipt."
          ],
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#clinker"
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
            "label": "Choose a clinker task",
            "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h.",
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
                "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h.",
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
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package help. Select the clinker entry for a native query, a fresh comparison, a saved session or an HTML view. Use an explicit clinker command before data filenames. The wrapper also accepts -h.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Package diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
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
      "label": "Read the TAFFISH package identity",
      "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately.",
      "baseCommand": [
        "taf-clinker",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately.",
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
          "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Package diagnostics appear on stderr."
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
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Observed release queries, compiled argv or the original files from isolated toy-data jobs, as identified by the cited receipt."
          ],
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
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
            "label": "Read the TAFFISH package identity",
            "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately.",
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
                "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately.",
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
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-version/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the packaging release and canonical repository. The wrapper also accepts -v. The clinker entry exposes the upstream version separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-version/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Package diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/host-version/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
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
      "label": "Preview the default packaged command",
      "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation.",
      "baseCommand": [
        "taf-clinker",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation.",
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
          "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Package diagnostics appear on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Optional terminal words following --compile are described in the help. This preview form compiles the default invocation."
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
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Observed release queries, compiled argv or the original files from isolated toy-data jobs, as identified by the cited receipt."
          ],
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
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
            "label": "Preview the default packaged command",
            "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation.",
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
                "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation.",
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
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/docker-compile-empty/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the shell generated for a bare invocation. At a terminal, append the target clinker and its arguments after --compile to preview a particular invocation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/docker-compile-empty/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Package diagnostics appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/docker-compile-empty/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      }
    },
    {
      "id": "#clinker",
      "class": "CommandLineTool",
      "label": "Compare and visualise annotated regions",
      "doc": "Compare annotated GenBank or GFF/GTF regions, reopen a saved clinker session or write a portable static HTML figure. Use named files or directories and leave stdin unused. Supply each GFF's matching FASTA. Use a fresh writable working directory for new outputs. CWL-staged resources and resolved link targets must also be accessible inside the release container. The program recursively scans directories and matches inputs by suffix.",
      "baseCommand": [
        "taf-clinker",
        "clinker"
      ],
      "inputs": [
        {
          "id": "files",
          "label": "Annotated region files",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read one or more annotated regions in the supplied order.\nValue: An ordered array of GenBank (.gbk, .gb, .genbank, .gbf, .gbff) or GFF/GTF (.gff3, .gff, .gtf) files. The parser ignores other extensions.\nIf omitted: The program can instead scan directories, read an existing session or create an empty HTML view.\nConditions: For each GFF/GTF, stage its same-stem FASTA beside it. The release looks for .fa, .fsa, .fna, .fasta and .faa in that order. Use a nucleotide reference with matching sequence IDs. The container must see the staged files and their targets.\nExample: Select alpha.gbk and beta.gbk, or galpha.gff3 with galpha.fa plus gbeta.gff3 with gbeta.fa.",
          "secondaryFiles": [
            {
              "pattern": "^.fa",
              "required": false
            },
            {
              "pattern": "^.fsa",
              "required": false
            },
            {
              "pattern": "^.fna",
              "required": false
            },
            {
              "pattern": "^.fasta",
              "required": false
            },
            {
              "pattern": "^.faa",
              "required": false
            }
          ]
        },
        {
          "id": "directories",
          "label": "Directories of annotated regions",
          "type": [
            "null",
            {
              "type": "array",
              "items": "Directory"
            }
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Discover supported annotation files in directories and their descendants.\nValue: An ordered array of input directories. Recognized descendants are visited recursively. Explicit files precede these directories in this form.\nIf omitted: Only explicitly selected files or an existing session contribute regions.\nConditions: Keep each GFF/GTF and its reference in the same directory. Directory traversal order follows the filesystem. Select individual files to control display order. Avoid listing the same file twice through two routes.\nExample: Select the regions directory containing alpha.gbk and nested/beta.gbk."
        },
        {
          "id": "ranges",
          "label": "Record extraction ranges",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--ranges",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Retain features within the requested intervals when parsing annotated records.\nValue: One or more separate scaffold:start-end words with decimal endpoints. Use the exact GenBank record ID or GFF FASTA record ID.\nIf omitted: The entire record is parsed.\nConditions: An unmatched name leaves that record unfiltered. A repeated record uses its final interval. Both numbers must parse as digits. For GenBank, only fully contained features pass the range check.\nExample: Use [\"alpha.1:1-60\",\"beta.1:1-60\"] for the first toy coding regions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ranges",
            "short": "-r"
          }
        },
        {
          "id": "gene_functions",
          "label": "Gene function groups",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--gene_functions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Seed groups with gene labels supplied in a two-column CSV table.\nValue: Each line contains a gene label and a function label. Use exact gene labels from the session and omit a heading.\nIf omitted: With alignments, groups are built from stored links. With alignment disabled there can be no groups.\nConditions: The CSV reader expects exactly two values per row. Similarity links can also cause groups to be added or extended. Inspect the session groups and their gene identifiers.\nExample: Select functions.csv containing alpha_1,Group A.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene_functions",
            "short": "-gf"
          }
        },
        {
          "id": "colour_map",
          "label": "Function colours",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--colour_map",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Associate named functional groups with plot colours.\nValue: A two-column CSV of function label and colour, such as a CSS hex colour. Use the same function names as the gene table.\nIf omitted: Groups use the default display colours.\nConditions: A colour table on its own leaves the automatically constructed groups without an assigned colour in the session.\nExample: Select colours.csv containing Group A,#dd5544.",
          "taffish:cli": {
            "origin": "local",
            "long": "--colour_map",
            "short": "-cm"
          }
        },
        {
          "id": "dont_set_origin",
          "label": "Keep the GenBank origin",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--dont_set_origin"
          },
          "doc": "Purpose: Disable the repair of coding features that cross the origin of a circular GenBank sequence.\nValue: A switch with no following value.\nIf omitted: The GenBank loader inspects origin-crossing features and can shift their coordinates.\nConditions: This setting applies to GenBank input. Linear records in the toy example keep their coordinates.\nExample: Enable --dont_set_origin when retaining the original coordinate system.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dont_set_origin",
            "short": "-dso"
          }
        },
        {
          "id": "as_separate_clusters",
          "label": "One cluster per GenBank record",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--as_separate_clusters"
          },
          "doc": "Purpose: Create separate clusters from records within a multi-record GenBank input.\nValue: A switch with no following value.\nIf omitted: A fresh run creates one cluster per GenBank file, with multiple loci when the file has multiple records.\nConditions: The fresh GenBank loader honours this switch. The code that adds files to an existing session uses its default one-cluster-per-file loader.\nExample: Enable --as_separate_clusters for the two records in multi.gbk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--as_separate_clusters",
            "short": "-asc"
          }
        },
        {
          "id": "no_align",
          "label": "Skip fresh pairwise alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--no_align"
          },
          "doc": "Purpose: Load fresh regions and optional functional groups without aligning them.\nValue: A switch with no following value.\nIf omitted: A fresh job with two or more regions attempts pairwise alignment.\nConditions: A fresh no-align job can write a session and HTML. Summary and matrix files require stored alignments. Adding regions to an existing session calls its aligner even when this flag is present.\nExample: Enable --no_align when preparing a session of unaligned regions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_align",
            "short": "-na"
          }
        },
        {
          "id": "identity",
          "label": "Minimum alignment identity",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--identity"
          },
          "doc": "Purpose: Set the minimum sequence identity of a retained gene link.\nValue: A decimal fraction. For example 0.98 requests 98% identity.\nIf omitted: The comparison uses 0.3.\nConditions: Use a matching pair of regions. Links below the cutoff are dropped. A cutoff above one can remove every link yet still leave a stored comparison.\nExample: Set 0.98 to retain only the identical toy pair.",
          "taffish:cli": {
            "origin": "local",
            "long": "--identity",
            "short": "-i"
          }
        },
        {
          "id": "jobs",
          "label": "Alignment workers",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--jobs"
          },
          "doc": "Purpose: Select the number of parallel workers for pairwise alignments.\nValue: A positive integer requests that many workers. The CLI maps zero and negative values to the automatic worker setting.\nIf omitted: The CLI uses zero and lets the worker pool select the CPU count.\nConditions: This affects jobs that actually run comparisons. A fresh single cluster bypasses pairwise alignment.\nExample: Set 1 for the small resource-limited examples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--jobs",
            "short": "-j"
          }
        },
        {
          "id": "read_session",
          "label": "Read a saved session",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "--session",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Reopen an existing clinker session to print alignments, export a matrix or draw a new view.\nValue: A previously generated clinker JSON file, staged as a readable input.\nIf omitted: Use a separate writable session path to create or extend a session, or analyse fresh input files.\nConditions: Read-only replay uses the stored clusters and links. Adding regions causes the native program to replace the session at its input path. Use a private writable copy and the session path field for that task.\nExample: Select saved.json from a successful two-region run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--session",
            "short": "-s"
          }
        },
        {
          "id": "session_path",
          "label": "Writable session path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--session",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a new session or add regions to a pre-existing writable session.\nValue: A filename in the job directory, or an accessible path in a dedicated writable working area.\nIf omitted: A fresh comparison does not persist a session.\nConditions: The program checks whether the path already exists. With additional inputs it loads and rewrites an existing session, even without --force. Use a fresh filename to create a new session and a private writable copy to extend one.\nExample: Use session.json in an empty directory, or saved.json for a private copy prepared for extension.",
          "taffish:cli": {
            "origin": "local",
            "long": "--session",
            "short": "-s"
          }
        },
        {
          "id": "json_indent",
          "label": "Session JSON indentation",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--json_indent"
          },
          "doc": "Purpose: Set the number of spaces used when serializing session JSON.\nValue: An integer passed to the JSON writer.\nIf omitted: The serializer uses its default compact representation.\nConditions: Has an effect when a session is written or rewritten. Reopening a session without adding files leaves its original bytes intact.\nExample: Set 2 for two-space indentation.",
          "taffish:cli": {
            "origin": "local",
            "long": "--json_indent",
            "short": "-ji"
          }
        },
        {
          "id": "force",
          "label": "Overwrite the alignment summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--force"
          },
          "doc": "Purpose: Allow replacement of an existing file named by the summary option.\nValue: A switch with no following value.\nIf omitted: When the summary file exists, clinker retains it, prints the new summary on stdout and warns on stderr.\nConditions: This switch guards the alignment summary. A matrix, a static HTML file or a session being extended can be overwritten without it.\nExample: Enable --force to refresh links.csv in an existing job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force",
            "short": "-f"
          }
        },
        {
          "id": "summary",
          "label": "Alignment summary path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the per-gene alignment summary to a named file.\nValue: A writable output filename. Parent directories must already exist.\nIf omitted: The summary is printed on stdout when alignments exist.\nConditions: With zero stored comparisons no summary is written. An old file may survive. Inspect the chosen path, stderr and the identified output directory.\nExample: Use links.csv together with a comma delimiter.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "plot",
          "label": "Portable static HTML path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--plot",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a standalone interactive HTML visualisation to a file.\nValue: A filename to follow --plot. The HTML includes its scripts and styles.\nIf omitted: The job does not produce a visualisation.\nConditions: The parent directory must be writable. The native bare flag opens a temporary HTTP server on a loopback port and tries a browser. The batch field expects a filename. A visualisation can be produced with no sequence alignments.\nExample: Use plot.html to save the portable page.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot",
            "short": "-p"
          }
        },
        {
          "id": "delimiter",
          "label": "Alignment table separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--delimiter",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the separator used between columns of the pairwise summary.\nValue: A text separator that can pass unchanged through the TAFFISH word encoder.\nIf omitted: The result is a human-readable spaced table.\nConditions: The matrix always uses commas in this version. Shell-control characters such as a vertical bar are outside the profile's text transport. A native terminal call can use them with suitable quoting.\nExample: Use a comma for links.csv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--delimiter",
            "short": "-dl"
          }
        },
        {
          "id": "decimals",
          "label": "Summary decimal places",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--decimals"
          },
          "doc": "Purpose: Select precision when formatting link identity and similarity.\nValue: Use a nonnegative whole number of decimal places.\nIf omitted: The summary uses two decimal places.\nConditions: The native parser passes an explicit value to Python's precision formatter. Invalid precision text fails while formatting links. The field accepts integer precision.\nExample: Set 4 to display 0.9412.",
          "taffish:cli": {
            "origin": "local",
            "long": "--decimals",
            "short": "-dc"
          }
        },
        {
          "id": "hide_link_headers",
          "label": "Omit link column names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--hide_link_headers"
          },
          "doc": "Purpose: Remove the Query, Target, Identity and Similarity heading row.\nValue: A switch with no following value.\nIf omitted: The per-link column headers are included.\nConditions: With zero retained links and no text delimiter, the space-aligned formatter can fail on an empty table. A delimited table can instead be empty.\nExample: Enable --hide_link_headers for a heading-free delimited table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hide_link_headers",
            "short": "-hl"
          }
        },
        {
          "id": "hide_aln_headers",
          "label": "Omit cluster pair titles",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--hide_aln_headers"
          },
          "doc": "Purpose: Remove the per-alignment cluster-pair heading and underline.\nValue: A switch with no following value.\nIf omitted: Each comparison is introduced by its cluster pair.\nConditions: This is independent of the column heading switch. Set both for a table consisting solely of link rows.\nExample: Enable --hide_aln_headers to omit the alpha vs beta section title.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hide_aln_headers",
            "short": "-ha"
          }
        },
        {
          "id": "matrix",
          "label": "Cluster distance matrix path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--matrix_out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the release's normalized cluster-distance matrix.\nValue: A filename for a square matrix with row and column names. Its native separator is a comma, regardless of the suffix.\nIf omitted: No matrix file is requested.\nConditions: The matrix is generated only when pairwise alignments are stored. Its scores concern the clusters as a whole. Read gene-level identity from the separate pairwise summary. An existing matrix can be replaced without --force.\nExample: Use matrix.csv for labelled comma-separated cluster distances.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrix_out",
            "short": "-mo"
          }
        },
        {
          "id": "use_file_order",
          "label": "Plot in input order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--use_file_order"
          },
          "doc": "Purpose: Display clusters in the sequence supplied to the plot.\nValue: A switch with no following value.\nIf omitted: The plotter selects the ordering from the stored comparison.\nConditions: Provide a plot output. For deliberate ordering, list individual files rather than relying on directory traversal.\nExample: Enable --use_file_order with beta.gbk before alpha.gbk.",
          "taffish:cli": {
            "origin": "local",
            "long": "--use_file_order",
            "short": "-ufo"
          }
        },
        {
          "id": "help",
          "label": "Read native clinker help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the upstream parser options and input and output descriptions.\nValue: A switch without a value.\nIf omitted: This query is not requested.\nConditions: Use this query alone without region or output fields.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read native clinker version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Print clinker v0.0.32 from the installed Python distribution.\nValue: A switch without a value.\nIf omitted: This query is not requested.\nConditions: Use this query alone without region or output fields.\nExample: Enable --version.",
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
          "doc": "Gene-pair labels, identity and similarity appear on stdout when a summary file is omitted or an existing summary file is retained. Native help and version queries also print here. Some jobs produce an empty stdout file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Matching alignment or matrix tables",
          "doc": "Tables matching a known suffix in the working directory or one immediate child. Identify the summary and matrix by the exact paths supplied. Pre-existing matching tables may also be collected.",
          "outputBinding": {
            "glob": [
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt"
            ]
          }
        },
        {
          "id": "sessions",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Matching saved sessions",
          "doc": "JSON files in the job directory or one immediate child. Inspect the supplied session path and real cluster, gene and link counts. A session loaded elsewhere can remain outside this collection.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "plots",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Matching static visualisations",
          "doc": "Self-contained HTML files in the job directory or one immediate child. Verify the requested basename and the clusters it contains.",
          "outputBinding": {
            "glob": [
              "*.html",
              "*/*.html",
              "*.htm",
              "*/*.htm"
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
          "doc": "Gene-pair labels, identity and similarity appear on stdout when a summary file is omitted or an existing summary file is retained. Native help and version queries also print here. Some jobs produce an empty stdout file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress, input errors, overwrite warnings and tracebacks are written to stderr. A lack of recognized files can report an error here and return zero. Check the named output files and their contents."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Bare --plot starts a temporary in-container loopback web server and tries to open a browser. The portable batch form binds --plot with an explicit filename."
        ],
        "missingOutputs": [
          "CWL collects matching, non-hidden outputs in its working directory and one immediate non-hidden subdirectory. Nested, external, hidden or differently suffixed results require separate retrieval. Standard error is in the runner log."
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
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Observed release queries, compiled argv or the original files from isolated toy-data jobs, as identified by the cited receipt."
          ],
          "evidence": "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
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
            "key": "input",
            "label": "Input annotations",
            "inputs": [
              {
                "input": "files"
              },
              {
                "input": "directories"
              },
              {
                "input": "ranges"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              }
            ]
          },
          {
            "key": "groups",
            "label": "Gene groups",
            "inputs": [
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              }
            ]
          },
          {
            "key": "alignment",
            "label": "Alignment choices",
            "inputs": [
              {
                "input": "no_align"
              },
              {
                "input": "identity"
              },
              {
                "input": "jobs"
              }
            ]
          },
          {
            "key": "session",
            "label": "Session files",
            "inputs": [
              {
                "input": "read_session"
              },
              {
                "input": "session_path"
              },
              {
                "input": "json_indent"
              }
            ]
          },
          {
            "key": "output",
            "label": "Files and formatting",
            "inputs": [
              {
                "input": "force"
              },
              {
                "input": "summary"
              },
              {
                "input": "plot"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "decimals"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "matrix"
              },
              {
                "input": "use_file_order"
              }
            ]
          },
          {
            "key": "queries",
            "label": "Native queries",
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
        "rules": [
          {
            "key": "one-session-value",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "read_session"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "session_path"
                    }
                  }
                ]
              }
            },
            "doc": "Choose one representation of the native --session path per job.",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "staged-session-read-only",
            "severity": "error",
            "assert": {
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
                    "op": "all",
                    "args": [
                      {
                        "op": "defined",
                        "ref": {
                          "input": "directories"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "directories"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "If the session is a staged input File, replay it without adding regions. Extending requires a private writable session path.",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "read_session"
              }
            }
          },
          {
            "key": "nonnegative-precision",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "decimals"
              },
              "value": 0
            },
            "doc": "Supply a nonnegative whole number for the link formatter precision.",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "decimals"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read native clinker help",
            "doc": "Print the upstream parser options and input and output descriptions.",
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
                "doc": "Print the upstream parser options and input and output descriptions.",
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
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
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
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read native clinker version",
            "doc": "Print clinker v0.0.32 from the installed Python distribution.",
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
                "doc": "Print clinker v0.0.32 from the installed Python distribution.",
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
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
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
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "compare",
            "label": "Compare fresh annotated regions",
            "doc": "Choose two regions with the same-stem reference for every GFF. Read the pairwise summary from stdout or request named outputs. A fresh single file containing one cluster skips alignment.",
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
                "input": "jobs"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "decimals"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "session_path"
              },
              {
                "input": "plot"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose two regions with the same-stem reference for every GFF. Read the pairwise summary from stdout or request named outputs. A fresh single file containing one cluster skips alignment.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "gff",
                "doc": "Stage both GFF3 files alongside their FASTA companions.",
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
                        "location": "galpha.gff3"
                      },
                      {
                        "class": "File",
                        "location": "gbeta.gff3"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "folder",
                "doc": "Scan readable annotated files recursively inside one staged directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directories"
                    },
                    "value": [
                      {
                        "class": "Directory",
                        "location": "regions"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "mixed",
                "doc": "Read the named GenBank file and the staged GFF/Fasta pair.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "gbeta.gff3"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compare",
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "directories"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "directories"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table-files",
              "session-file",
              "static-html",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "write-tables",
            "label": "Write alignments and cluster distances",
            "doc": "Save the summary and matrix to separate paths. An identity is a per-gene fraction. The matrix is comma-separated and reports normalized cluster distances.",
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
                "input": "jobs"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "decimals"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "use_file_order"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "decimals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the summary and matrix to separate paths. An identity is a per-gene fraction. The matrix is comma-separated and reports normalized cluster distances.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "matrix.tsv"
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  },
                  {
                    "ref": {
                      "input": "decimals"
                    },
                    "value": 4
                  }
                ]
              },
              {
                "key": "no-headings",
                "doc": "Save only formatted link rows and a separate distance matrix.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "matrix.csv"
                  },
                  {
                    "ref": {
                      "input": "hide_link_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hide_aln_headers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  },
                  {
                    "ref": {
                      "input": "decimals"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "overwrite",
                "doc": "Replace an existing summary and generate a fresh matrix.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "matrix.csv"
                  },
                  {
                    "ref": {
                      "input": "force"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-write-tables",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "summary"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "matrix"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table-files",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "cutoff",
            "label": "Filter links by identity",
            "doc": "Adjust the per-link cutoff and inspect the retained gene pairs. A strict cutoff can leave an alignment with zero links.",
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
                "input": "jobs"
              },
              {
                "input": "identity"
              },
              {
                "input": "summary"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "directories"
              },
              {
                "input": "session_path"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "identity"
              },
              {
                "input": "summary"
              },
              {
                "input": "delimiter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Adjust the per-link cutoff and inspect the retained gene pairs. A strict cutoff can leave an alignment with zero links.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "identity"
                    },
                    "value": 0.98
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cutoff",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "identity"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table-files",
              "session-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "range",
            "label": "Select record intervals",
            "doc": "Use complete record accessions and positive decimal coordinates. The final occurrence of an accession determines its interval. Compare session gene labels to the full inputs.",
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
                "input": "jobs"
              },
              {
                "input": "ranges"
              },
              {
                "input": "session_path"
              },
              {
                "input": "directories"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "ranges"
              },
              {
                "input": "session_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use complete record accessions and positive decimal coordinates. The final occurrence of an accession determines its interval. Compare session gene labels to the full inputs.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ranges"
                    },
                    "value": [
                      "alpha.1:1-60",
                      "beta.1:1-60"
                    ]
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  }
                ]
              },
              {
                "key": "last-wins",
                "doc": "Use the last range for alpha.1.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ranges"
                    },
                    "value": [
                      "alpha.1:1-60",
                      "alpha.1:61-117",
                      "beta.1:1-60"
                    ]
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-range",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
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
                            "input": "ranges"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ranges"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "multi-record",
            "label": "Separate records in fresh GenBank input",
            "doc": "For multi.gbk, splitting the records produces two clusters that can be aligned. Omitting the switch makes one cluster with two loci.",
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
                "input": "as_separate_clusters"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "jobs"
              },
              {
                "input": "session_path"
              },
              {
                "input": "directories"
              },
              {
                "input": "summary"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "jobs"
              },
              {
                "input": "session_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "For multi.gbk, splitting the records produces two clusters that can be aligned. Omitting the switch makes one cluster with two loci.",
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
                        "location": "multi.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "as_separate_clusters"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dont_set_origin"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-multi-record",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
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
                            "input": "as_separate_clusters"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "as_separate_clusters"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session-file",
              "table-files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "skip",
            "label": "Load annotations without fresh alignment",
            "doc": "Write a session or static HTML from annotations with alignment disabled. Look at the session's alignment and link counts. The summary and matrix may be absent.",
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
                "input": "jobs"
              },
              {
                "input": "no_align"
              },
              {
                "input": "session_path"
              },
              {
                "input": "plot"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "decimals"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "no_align"
              },
              {
                "input": "session_path"
              },
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write a session or static HTML from annotations with alignment disabled. Look at the session's alignment and link counts. The summary and matrix may be absent.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "no_align"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "one-region",
                "doc": "Load one region into a portable session without running a comparison.",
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
                        "location": "alpha.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_align"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-skip",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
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
                            "input": "no_align"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_align"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "session_path"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "plot"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session-file",
              "static-html",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "groups",
            "label": "Assign and colour groups",
            "doc": "Use a two-column file matching the gene labels, optionally add function colours, and inspect the saved group membership.",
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
                "input": "jobs"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "no_align"
              },
              {
                "input": "session_path"
              },
              {
                "input": "directories"
              },
              {
                "input": "plot"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "no_align"
              },
              {
                "input": "session_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a two-column file matching the gene labels, optionally add function colours, and inspect the saved group membership.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gene_functions"
                    },
                    "value": {
                      "class": "File",
                      "location": "functions.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "colour_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "colours.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_align"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  }
                ]
              },
              {
                "key": "align",
                "doc": "Use both function labels and similarity links on a fresh aligned pair.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "gene_functions"
                    },
                    "value": {
                      "class": "File",
                      "location": "functions.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "colour_map"
                    },
                    "value": {
                      "class": "File",
                      "location": "colours.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "plot.html"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "gene_functions"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session-file",
              "static-html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "new-session",
            "label": "Save a new comparison",
            "doc": "Use a new filename in a writable directory. If the filename already holds a session, the native program follows its session-extension branch.",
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
                "input": "jobs"
              },
              {
                "input": "session_path"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "decimals"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "session_path"
              },
              {
                "input": "json_indent"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a new filename in a writable directory. If the filename already holds a session, the native program follows its session-extension branch.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  },
                  {
                    "ref": {
                      "input": "json_indent"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "all-products",
                "doc": "Persist the raw comparison, its human-readable summary, distance matrix and visualisation.",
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
                        "location": "alpha.gbk"
                      },
                      {
                        "class": "File",
                        "location": "beta.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "session.json"
                  },
                  {
                    "ref": {
                      "input": "json_indent"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "matrix.tsv"
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "decimals"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-new-session",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "session_path"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session-file",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "reopen",
            "label": "Reopen a saved session",
            "doc": "Choose an existing session File, add no new regions, and inspect or reformat its stored comparisons. The raw input session remains readable and retains its contents.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "read_session"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "files"
              },
              {
                "input": "directories"
              },
              {
                "input": "decimals"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "use_file_order"
              }
            ],
            "common": [
              {
                "input": "read_session"
              },
              {
                "input": "summary"
              },
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "delimiter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an existing session File, add no new regions, and inspect or reformat its stored comparisons. The raw input session remains readable and retains its contents.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "read_session"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.json"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  },
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": "matrix.tsv"
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  }
                ]
              },
              {
                "key": "stdout",
                "doc": "Read the stored comparisons on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "read_session"
                    },
                    "value": {
                      "class": "File",
                      "location": "saved.json"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reopen",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "read_session"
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "directories"
                                }
                              },
                              {
                                "op": "count",
                                "ref": {
                                  "input": "directories"
                                },
                                "min": 1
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
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table-files",
              "static-html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "extend",
            "label": "Add regions to a private writable session",
            "doc": "Prepare a writable copy of a valid two-region saved.json in the job directory or shared working area before launch. Add new annotations. With gamma the saved comparison grows to three regions and three aligned pairs. The program rewrites the copy.",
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
                "input": "session_path"
              },
              {
                "input": "jobs"
              },
              {
                "input": "summary"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "decimals"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "no_align"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "session_path"
              },
              {
                "input": "jobs"
              },
              {
                "input": "summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Prepare a writable copy of a valid two-region saved.json in the job directory or shared working area before launch. Add new annotations. With gamma the saved comparison grows to three regions and three aligned pairs. The program rewrites the copy.",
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
                        "location": "gamma.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "saved.json"
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "summary"
                    },
                    "value": "links.csv"
                  }
                ]
              },
              {
                "key": "native-no-align",
                "doc": "Adding gamma to an existing writable copy still invokes alignment when --no_align is supplied.",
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
                        "location": "gamma.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "session_path"
                    },
                    "value": "saved.json"
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "no_align"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-extend",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "session_path"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "table-files",
              "session-file",
              "static-html",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "html",
            "label": "Write a portable comparison view",
            "doc": "Request a named HTML document. Open the returned file to inspect regions and links. Use an explicit file list to control the requested ordering.",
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
                "input": "jobs"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "plot"
              },
              {
                "input": "directories"
              },
              {
                "input": "gene_functions"
              },
              {
                "input": "colour_map"
              },
              {
                "input": "dont_set_origin"
              },
              {
                "input": "as_separate_clusters"
              },
              {
                "input": "ranges"
              },
              {
                "input": "identity"
              },
              {
                "input": "decimals"
              },
              {
                "input": "delimiter"
              },
              {
                "input": "hide_link_headers"
              },
              {
                "input": "hide_aln_headers"
              },
              {
                "input": "force"
              },
              {
                "input": "json_indent"
              },
              {
                "input": "no_align"
              }
            ],
            "common": [
              {
                "input": "files"
              },
              {
                "input": "jobs"
              },
              {
                "input": "use_file_order"
              },
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request a named HTML document. Open the returned file to inspect regions and links. Use an explicit file list to control the requested ordering.",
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
                        "location": "beta.gbk"
                      },
                      {
                        "class": "File",
                        "location": "alpha.gbk"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "jobs"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "use_file_order"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "plot.html"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-html",
                "severity": "error",
                "assert": {
                  "op": "all",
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "directories"
                              }
                            },
                            {
                              "op": "count",
                              "ref": {
                                "input": "directories"
                              },
                              "min": 1
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "plot"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "static-html",
              "changes"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "blank-view",
            "label": "Write an empty HTML view",
            "doc": "Supply an HTML filename without region data or a session. The resulting view has no clusters or links.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "plot"
              },
              {
                "input": "files"
              },
              {
                "input": "directories"
              },
              {
                "input": "read_session"
              },
              {
                "input": "session_path"
              }
            ],
            "common": [
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an HTML filename without region data or a session. The resulting view has no clusters or links.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "blank.html"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blank-view",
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "directories"
                                }
                              },
                              {
                                "op": "count",
                                "ref": {
                                  "input": "directories"
                                },
                                "min": 1
                              }
                            ]
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "read_session"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "session_path"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "plot"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "static-html"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "no-input",
            "label": "Recognize a missing-data diagnostic",
            "doc": "An empty native call reports No files provided! on stderr and exits zero. Inspect stderr and the requested files.",
            "kind": "query",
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
                "input": "directories"
              },
              {
                "input": "read_session"
              },
              {
                "input": "session_path"
              },
              {
                "input": "plot"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "An empty native call reports No files provided! on stderr and exits zero. Inspect stderr and the requested files.",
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
                "key": "select-no-input",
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
                            "op": "all",
                            "args": [
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "directories"
                                }
                              },
                              {
                                "op": "count",
                                "ref": {
                                  "input": "directories"
                                },
                                "min": 1
                              }
                            ]
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "read_session"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "session_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "plot"
                        }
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
                    },
                    {
                      "op": "not",
                      "arg": {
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
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
                  "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Gene-pair labels, identity and similarity appear on stdout when a summary file is omitted or an existing summary file is retained. Native help and version queries also print here. Some jobs produce an empty stdout file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress, input errors, overwrite warnings and tracebacks are written to stderr. A lack of recognized files can report an error here and return zero. Check the named output files and their contents.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          },
          {
            "key": "table-files",
            "label": "Alignment summaries and cluster distances",
            "doc": "The summary reports gene-pair identity and similarity. The matrix contains normalized cluster distances in a comma-separated square table. Find each by its exact requested path. Stored comparisons are required. If an existing summary is retained, stdout contains its new rows.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ],
            "output": "tables"
          },
          {
            "key": "session-file",
            "label": "Saved clinker session",
            "doc": "Serializes order, clusters, loci, genes, groups, alignments and links. A pure reopen leaves the original bytes intact. Extending an existing session rewrites its file. Compare stored link and alignment counts to measure what was aligned.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ],
            "output": "sessions"
          },
          {
            "key": "static-html",
            "label": "Portable HTML comparison view",
            "doc": "Carries the plot data, JavaScript and styles in one file. A blank or unaligned view can still be a valid HTML file.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ],
            "output": "plots"
          },
          {
            "key": "changes",
            "label": "Existing output files",
            "doc": "Matrix and HTML destinations can be overwritten without --force. A new alignment summary can be redirected to stdout, while a no-align run can leave older files untouched.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/main.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/classes.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/align.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/formatters.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/source/image/clinker/plot.py",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/image-01/clinker-help/stdout",
              "../../../../../../logs/bio/tools/clinker/0.0.32-r1/rev-1/native-check-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The real tagged wrapper, installed parser and synthetic region jobs cover the stated forms. File contents, writable session paths, exact co-staging, option transport and output freshness require runtime checks. Bare --plot is documented as an interactive terminal operation."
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
