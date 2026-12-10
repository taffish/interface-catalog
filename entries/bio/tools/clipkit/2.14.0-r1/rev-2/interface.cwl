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
  "taffish:entryBasis": "The exact package exposes its host help, package version, compiler preview and one owned upstream console, clipkit. Use an explicit clipkit before a filename, including after the wrapper delimiter. Upstream libraries supply internal readers and writers.",
  "taffish:app": {
    "repository": "https://github.com/taffish/clipkit",
    "name": "clipkit",
    "version": "2.14.0-r1",
    "command": "taf-clipkit"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a ClipKIT task",
      "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h.",
      "baseCommand": [
        "taf-clipkit",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h.",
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
          "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Consult stderr for host diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#package-compile",
            "#clipkit"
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
            "label": "Choose a ClipKIT task",
            "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h.",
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
                "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h.",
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
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Open the package guide. Choose the native ClipKIT entry for alignment filtering, format conversion, validation or upstream queries. The host also accepts -h.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Consult stderr for host diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-help/stdout"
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
      "label": "Read the package identity",
      "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry.",
      "baseCommand": [
        "taf-clipkit",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry.",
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
          "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Consult stderr for host diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the package identity",
            "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry.",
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
                "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry.",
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
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the canonical packaging repository and full version including the release revision. The host also accepts -v. To query the upstream version select the native entry.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Consult stderr for host diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/host-version/stdout"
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
      "label": "Preview the packaged default command",
      "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read.",
      "baseCommand": [
        "taf-clipkit",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read.",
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
          "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Consult stderr for host diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Custom compiler argv is documented as a manual call. The bound entry compiles the default invocation."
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
          "evidence": "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview the packaged default command",
            "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read.",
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
                "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read.",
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
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/docker-compile-empty/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the bare package. At a terminal, append clipkit and arguments to --compile to inspect that specific invocation. No alignment is read.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/docker-compile-empty/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Consult stderr for host diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/host-01/docker-compile-empty/stdout"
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
      "id": "#clipkit",
      "class": "CommandLineTool",
      "label": "ClipKIT alignment trimming",
      "doc": "Select a task for one aligned sequence file. At the host use taf-clipkit clipkit before the filename. Normal runs write retained original columns in row order. Check the retained file and site log against the original rows before interpreting JSON or HTML. No reference database is needed. When stop masking is enabled, the retained and complementary files both contain the masked characters for their selected input columns.",
      "baseCommand": [
        "taf-clipkit",
        "clipkit"
      ],
      "inputs": [
        {
          "id": "help",
          "label": "Read native ClipKIT help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--help"
          },
          "doc": "Purpose: Print the installed CLI usage, options, formats and modes to stdout.\nValue: Enable this switch without a following value.\nIf omitted: Normal parsing continues.\nConditions: Use alone through the explicit native command.\nExample: Enable --help with no alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--version"
          },
          "doc": "Purpose: Print the upstream ClipKIT version to stdout.\nValue: Enable this switch without a following value.\nIf omitted: Normal parsing continues.\nConditions: Use alone to query the scientific program. The packaging release has a separate entry.\nExample: Enable --version with no alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-v"
          }
        },
        {
          "id": "alignment",
          "label": "Aligned sequences",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one multiple sequence alignment with equally wide rows. Column numbers refer to this input.\nValue: A readable File such as a multi-FASTA alignment or an ECOMP archive.\nIf omitted: Supply a shared input path instead, or select a native query.\nConditions: The process requires a filename rather than stdin. Give a distinct writable output when the input is staged read-only. A two-row file with identifiers but zero alignment width can pass validation. Computing trimming statistics for that file raises division by zero, including in a dry run. Stop masking requires a nucleotide alignment whose width is divisible by three.\nExample: Use toy.fa with four labelled rows, and select out.fa for output."
        },
        {
          "id": "input_path",
          "label": "Alignment already accessible by path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read an alignment at a path that already exists in the command working directory or a shared mount.\nValue: One filename understood by both the launcher and container.\nIf omitted: Use the staged alignment field for a portable File input.\nConditions: Choose one input representation. Implicit output is a sibling of this input, so the parent must be writable.\nExample: Prepare a private working copy named source.input and enter source.input."
        },
        {
          "id": "output_path",
          "label": "Retained alignment filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the retained columns in input row order to this pathname. The name also determines sibling log, complement and default report names.\nValue: A distinct writable pathname. An extension alone does not change the writer.\nIf omitted: Append .clipkit to the complete input pathname.\nConditions: A normal run can replace an existing output. For a read-only staged input use a relative output in the job directory. The parent must already exist.\nExample: Use out.fa in a fresh job directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "mode",
          "label": "Column selection method",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--mode",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the statistic or explicit column list that determines which positions to remove.\nValue: Accepted spellings: smart-gap, entropy, gappy, block-gappy, gappyout, composition-bias, heterotachy, kpic, kpic-smart-gap, kpic-gappy, kpi, kpi-smart-gap, kpi-gappy, cst, c3. gappy uses a fixed gap fraction, block-gappy requires adjacent qualifying sites, smart-gap and gappyout infer cutoffs. kpi keeps informative columns; kpic also keeps constants. Their suffix adds a fixed or inferred gap filter. entropy measures diversity, composition-bias measures skew, heterotachy uses a guide tree, cst reads a list and c3 removes every third position.\nIf omitted: Use smart-gap, or gappy when a numeric gaps argument is supplied. A valueless -m has the same selection behavior here.\nConditions: CST needs a two-column table. c3 conflicts with codon expansion.\nExample: Use c3 to remove input columns 3, 6, 9 and so on.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mode",
            "short": "-m"
          }
        },
        {
          "id": "sequence_type",
          "label": "Sequence alphabet",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--sequence_type",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the alphabet used to interpret ambiguous symbols, score columns and choose default gaps.\nValue: nt or NT for nucleotides, aa or AA for amino acids.\nIf omitted: Inspect the first row after removing the amino-acid gap symbols. If fewer than 200 characters remain, use the combined rows. An alphabet wholly compatible with the recognized nucleotide symbols is classified as nt.\nConditions: A short protein alignment may contain only letters also recognized as nucleotide symbols. Give aa explicitly when that is the intended alphabet.\nExample: Use nt on ambiguity-nt.fa and aa on ambiguity-aa.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sequence_type",
            "short": "-s"
          }
        },
        {
          "id": "gaps",
          "label": "Unavailable-cell or score cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--gaps"
          },
          "doc": "Purpose: Set the fraction of unavailable cells for fixed gap filtering, or the selected per-site score threshold.\nValue: Typically 0.0 to 1.0. With missing, a column containing two A and two R reaches a 0.5 cutoff even when the only configured gap is a dash.\nIf omitted: Fixed gap modes start at 0.9. Score modes use 0.8. Dynamic modes compute their cutoff.\nConditions: An explicit threshold alone selects gappy. Dynamic modes ignore an explicit threshold with a warning. KPI-gappy tests strictly above the boundary. KPIC-gappy and gappy include equality. The parser also accepts out-of-range numbers. The reported entropy of original column 4 in mixed-case.fa is 0.8113. Entropy trimming removes that column at 0.8113 and retains it at 0.81131. The comparison uses the four-decimal site score.\nExample: Use 0.5 on ambiguity-nt.fa and inspect original column 1 in the per-site log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaps",
            "short": "-g"
          }
        },
        {
          "id": "gap_characters",
          "label": "Configured gap markers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--gap_characters",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace the default marker set used before scoring columns.\nValue: One string of characters without separators. Gap lookup folds letter case in this release.\nIf omitted: Nucleotide defaults include -?*XxNn. Protein defaults include -?*Xx.\nConditions: A configured gap takes precedence over fractional contributions. In the missing policy the unavailable track also includes recognized ambiguities. The separate descriptive gap and ambiguity tracks may overlap. When stop masking is active, a calculation adds dash to a supplied gap set that omits it. Validation can list only the supplied characters. In the eight-row mixed-case example, both N and n match a configured N, giving a fraction of 0.5 in original column 1.\nExample: Supply a dash on ambiguity-nt.fa to see how the selected policy handles its unconfigured R characters.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gap_characters",
            "short": "-gc"
          }
        },
        {
          "id": "input_format",
          "label": "Input alignment format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--input_file_format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Force the decoder for the input instead of probing formats.\nValue: Parser choices: fasta, clustal, maf, mauve, phylip, phylip_sequential, phylip_relaxed, stockholm, ecomp.\nIf omitted: Try the ECOMP header and then native readers until one accepts the file.\nConditions: The explicit reader in this release passes phylip_sequential and phylip_relaxed straight to Biopython, which rejects those spellings. Automatic strict parsing of relaxed input can corrupt names and sequences without failing. On the 18-column long-name fixture it reports 23 original columns and repeats the same ID four times. Compare names and widths to the original file.\nExample: Use fasta for toy.fa or ecomp for archive.ecomp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--input_file_format",
            "short": "-if"
          }
        },
        {
          "id": "output_format",
          "label": "Output alignment format",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--output_file_format",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the writer for both retained and removed columns.\nValue: Parser choices: fasta, clustal, maf, mauve, phylip, phylip_sequential, phylip_relaxed, stockholm, ecomp. Use underscore spellings for the two PHYLIP variants.\nIf omitted: Write the detected input format, independently of the output suffix.\nConditions: Writers have format-specific identifier and annotation behavior. Check output row names and lengths; validation alone does not exercise the writer.\nExample: Use fasta when reading archive.ecomp and writing out.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output_file_format",
            "short": "-of"
          }
        },
        {
          "id": "auxiliary",
          "label": "Custom site table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--auxiliary_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Specify original alignment columns for cst trimming.\nValue: Text file with one 1-based integer, a tab, and trim or keep per row. Blank lines are skipped; actions are case-insensitive.\nIf omitted: CST reports a missing-table diagnostic. Other modes do not consult the list.\nConditions: A trim row selects exactly the listed trim positions even alongside keep rows. With only keep rows all unlisted sites are removed. Use distinct coordinates within the original alignment. Empty lists select every column for removal. In this release a keep row for every site combined with a complement request can leave a complete main alignment before failing on the complement.\nExample: In trim.tsv put 2 and 7 on separate trim rows, or supply keep.tsv with keep rows for 3 and 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--auxiliary_file",
            "short": "-a"
          }
        },
        {
          "id": "site_log",
          "label": "Write original-column decisions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--log"
          },
          "doc": "Purpose: Create <output>.log with the original 1-based position, decision, classification and effective unavailable fraction for each site.\nValue: Enable this switch without a following value.\nIf omitted: No per-site table is requested.\nConditions: A real run opens the log before decoding. An unreadable alignment can leave an empty log. In this release a valid all-trim run can write a complete log, zero-width FASTA rows, the complement and reports. Masking replaces characters before the effective fractions are computed. Compare the log's fourth column with site_gappyness in the HTML payload.\nExample: Enable --log and look up original column 1 in out.fa.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log",
            "short": "-l"
          }
        },
        {
          "id": "complement",
          "label": "Write removed columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--complementary"
          },
          "doc": "Purpose: Write <output>.complement using the removed original columns for every row in the requested format.\nValue: Enable this switch without a following value.\nIf omitted: Only the retained alignment is written.\nConditions: Suppressed by dry_run and validate_only. The complement can repeat a column if CST lists it twice or both end runs cover the full alignment. Compare against unique original positions. On stops.fa, codon expansion with a 1.1 gap cutoff selects zero columns for removal. Requesting the complement can raise TypeError after the retained file and log are written. Omit the complement for this no-removal case.\nExample: Enable --complementary and compare out.fa.complement with the trim rows of out.fa.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--complementary",
            "short": "-c"
          }
        },
        {
          "id": "codon",
          "label": "Expand selected sites to triplets",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--codon"
          },
          "doc": "Purpose: Remove every position in the original triplet containing a selected site, starting at column 1.\nValue: Enable this switch without a following value.\nIf omitted: Apply the selected mask to individual positions.\nConditions: Cannot be combined with c3. Final partial triplets stop at the input length. When also given ends_only, codon expansion takes priority. Stop masking uses this switch even when your requested threshold keeps every column.\nExample: Use --codon with a fixed gap cutoff on short.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--codon",
            "short": "-co"
          }
        },
        {
          "id": "ends_only",
          "label": "Limit removal to alignment ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--ends_only"
          },
          "doc": "Purpose: Retain candidate trim blocks in the interior and remove leading or trailing runs selected by the method.\nValue: Enable this switch without a following value.\nIf omitted: Interior selected columns are also removed.\nConditions: Custom CST lists bypass this end filter. For calculated masks, codon expansion takes priority.\nExample: Use --ends_only with a 0.5 gap cutoff on toy.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ends_only",
            "short": "-eo"
          }
        },
        {
          "id": "threads",
          "label": "Worker request",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--threads"
          },
          "doc": "Purpose: Request parallel workers for methods that use them.\nValue: A positive integer. Small KPI/KPIC jobs use one effective worker despite a larger request.\nIf omitted: Request one worker.\nConditions: Read threads_requested and threads_effective in a completed run. Validation records only the request.\nExample: Request 2 for KPI on toy.fa and compare the two JSON fields.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress routine messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Disable ordinary run progress and statistics logging.\nValue: Enable this switch without a following value.\nIf omitted: Routine messages remain visible on the process streams.\nConditions: Earlier argument warnings, argparse failures and uncaught exceptions can still be printed.\nExample: Enable --quiet when writing report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet",
            "short": "-q"
          }
        },
        {
          "id": "dry_run",
          "label": "Compute the mask without writing alignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--dry_run"
          },
          "doc": "Purpose: Compute the cutoff and statistics, and skip the retained alignment, complement and site log.\nValue: Enable this switch without a following value.\nIf omitted: Run the selected operation normally.\nConditions: Explicit JSON and HTML reports are still written. Existing alignment files can remain from an older run.\nExample: Enable --dry_run and request both report.json and plot.html.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dry_run"
          }
        },
        {
          "id": "validate",
          "label": "Check input and settings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--validate_only"
          },
          "doc": "Purpose: Decode the input, resolve settings and check a CST table if supplied.\nValue: Enable this switch without a following value.\nIf omitted: Continue to actual trimming or a dry run.\nConditions: When both switches are given, validation wins. Optional JSON has status validated and no trimming statistics. HTML is skipped. With stop masking requested, validated JSON can have zero occurrences even for a file that yields six on computation.\nExample: Enable --validate_only and request report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--validate_only"
          }
        },
        {
          "id": "json_default",
          "label": "Write JSON beside the output name",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--report_json"
          },
          "doc": "Purpose: Request <output>.report.json via the bare optional flag.\nValue: Enable this switch without a following value.\nIf omitted: JSON is omitted unless an explicit report path is supplied.\nConditions: Use either the bare switch or a named JSON path. Validation and simulation can both write JSON.\nExample: Enable the bare flag with output out.fa to write out.fa.report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_json"
          }
        },
        {
          "id": "json_path",
          "label": "Named run JSON",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--report_json",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write settings and, after a computed trim, column counts and the applied threshold.\nValue: One writable report pathname.\nIf omitted: No JSON unless its bare flag is enabled.\nConditions: The validated report has no stats or effective thread count. Paths must differ from data, logs and HTML. The report records ambiguity_handling and the resolved sequence_type. Per-column scores are in the HTML. Within stop_codon_masking, terminal_masked and internal_masked count occurrences across rows. Compare stats.trimmed_length with retained alignment widths for distinct removed columns.\nExample: Use report.json.",
          "taffish:cli": {
            "origin": "local",
            "long": "--report_json"
          }
        },
        {
          "id": "plot_default",
          "label": "Write HTML beside the output name",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--plot_trim_report"
          },
          "doc": "Purpose: Request <output>.trim_report.html via the bare optional flag.\nValue: Enable this switch without a following value.\nIf omitted: HTML is omitted unless an explicit report path is supplied.\nConditions: Use either the bare flag or a named HTML path. Validation skips the plot.\nExample: Enable the bare flag with output out.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot_trim_report"
          }
        },
        {
          "id": "plot_path",
          "label": "Named interactive HTML report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--plot_trim_report",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write per-column tracks, a bounded alignment preview and embedded decisions.\nValue: One writable HTML pathname.\nIf omitted: No HTML unless the bare plot flag is enabled.\nConditions: A dry run can generate HTML. Its embedded trimmed_positions are zero-based; site log positions are one-based. Duplicate CST trim entries may inflate the plot count. For each original column, site_gap_fraction counts configured gaps, site_ambiguity counts recognized ambiguous cells, and site_resolved_fraction counts resolved cells under the specified alphabet. These descriptive tracks can overlap. site_gappyness gives the effective unavailable fraction used by the policy. Under stop masking the preview contains the working, masked rows.\nExample: Use plot.html and compare the embedded mask with out.fa.log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plot_trim_report"
          }
        },
        {
          "id": "stop_mask",
          "label": "Mask selected triplets in the input alignment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--remove_stop_codons",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Replace matching cells with three gap characters in the working alignment before calculating column statistics.\nValue: terminal selects the last complete triplet in each row, internal selects earlier complete triplets, and all selects both. The program recognizes DNA and RNA stop symbols without regard to case.\nIf omitted: Skip this masking step. The run JSON records a null mode and zero masked occurrences.\nConditions: Enable --codon and supply a nucleotide alignment with a width divisible by three. A triplet containing a configured gap is incomplete. Different rows can end at different complete triplets. The input file stays available for comparison.\nExample: Choose all with --codon on stops.fa. At a 0.6 gap threshold, report.json counts three terminal and three internal occurrences across five rows. The file out.fa contains six retained columns.",
          "taffish:cli": {
            "origin": "local",
            "long": "--remove_stop_codons"
          }
        },
        {
          "id": "ambiguity",
          "label": "How to count uncertain alignment symbols",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--ambiguity_handling",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how recognized ambiguous characters contribute to column selection and statistics. The original symbols are preserved in retained columns unless another option masks them.\nValue: missing adds recognized ambiguities to unavailable cells. fractional apportions them equally among possible states for entropy and composition statistics. literal treats them as individual states.\nIf omitted: Use missing. The JSON records the selected policy even during validation.\nConditions: The equivalent terminal spelling is --ambiguity-handling. Configured gaps take precedence. Fractional contributions do not establish repeated states for parsimony-informative classification. For the literal policy, lookup of configured gaps still folds case.\nExample: Use fractional on ambiguity-nt.fa with a dash as the only configured gap. The first column AARR has normalized entropy 0.8113.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ambiguity_handling"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help, version, routine progress, metrics and several early diagnostics use stdout. A native call with no arguments writes usage to stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "aligned_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Matching retained alignments",
          "doc": "A normal run writes the selected columns in original row order to the named file or <input>.clipkit. The suffix does not select the encoding. Compare each row to its source. Validation and dry runs skip this write. With stop masking enabled, affected triplets in retained rows contain dashes.",
          "outputBinding": {
            "glob": [
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.fas",
              "*/*.fas",
              "*.phy",
              "*/*.phy",
              "*.aln",
              "*/*.aln",
              "*.maf",
              "*/*.maf",
              "*.xmfa",
              "*/*.xmfa",
              "*.sto",
              "*/*.sto",
              "*.ecomp",
              "*/*.ecomp",
              "*.clipkit",
              "*/*.clipkit"
            ]
          }
        },
        {
          "id": "removed_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Removed-column alignments",
          "doc": "With --complementary a real run writes <output>.complement from the original columns selected for removal. Repeated CST positions can repeat columns in this file; the retained alignment removes each distinct position once. Stop masking also affects rows in the complement. When no column is removed, a complement request can fail after writing the retained alignment.",
          "outputBinding": {
            "glob": [
              "*.complement",
              "*/*.complement"
            ]
          }
        },
        {
          "id": "log_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Original-column logs",
          "doc": "The four whitespace-separated columns are original 1-based position, keep/trim decision, site class and effective unavailable fraction. A valid all-trim run writes one log row per input position. An input error can still leave an empty log. Under stop masking, the positions still refer to the input coordinate system and the gap fractions reflect the masked rows.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
            ]
          }
        },
        {
          "id": "json_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Run reports",
          "doc": "Open the exact JSON requested. A completed run counts original columns, retained columns, distinct removed columns and percentage rounded to three decimals. The status is also completed for dry runs, with dry_run true. Validation has status validated and no stats. ambiguity_handling records the selected policy. Individual column fractions appear in the HTML payload. stop_codon_masking counts per-row occurrences. On a validation-only run the requested mode is present with zero counts.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json"
            ]
          }
        },
        {
          "id": "html_files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Trim reports",
          "doc": "Open the requested HTML. Embedded trimmed_positions are zero-based; the preview covers at most 25 rows and 240 columns. Duplicate CST positions and overlapping end runs can inflate the plot and complement. Use output row lengths and the per-site log for distinct removals. site_gappyness reports the effective unavailable fraction. Compare site_gap_fraction, site_ambiguity and site_resolved_fraction at the same zero-based index. The tracks can overlap. The embedded preview and gap track use the masked rows. Use the original alignment to recover the characters at those coordinates.",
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
          "doc": "Native help, version, routine progress, metrics and several early diagnostics use stdout. A native call with no arguments writes usage to stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Argparse failures and unhandled exceptions use stderr. Some invalid settings print to stdout and return zero. Confirm the expected files in a clean directory."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Valueless -m and -s select the same release behavior as omitting these optional values; the form binds explicit modes and sequence types."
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
          "evidence": "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-29",
          "scope": [
            "Fixed linux/arm64 release, artificial alignments, native queries, settings, exit diagnostics and primary/secondary files."
          ],
          "evidence": "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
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
            "key": "query-fields",
            "label": "Upstream queries",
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
            "key": "source-fields",
            "label": "Input and site files",
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "input_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "auxiliary"
              }
            ]
          },
          {
            "key": "selection-fields",
            "label": "Column selection",
            "inputs": [
              {
                "input": "mode"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gaps"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "codon"
              },
              {
                "input": "ends_only"
              },
              {
                "input": "threads"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              }
            ]
          },
          {
            "key": "output-fields",
            "label": "Output and execution",
            "inputs": [
              {
                "input": "output_path"
              },
              {
                "input": "output_format"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "validate"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "one-alignment",
            "severity": "error",
            "assert": {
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
                      "input": "input_path"
                    }
                  }
                ]
              }
            },
            "doc": "Supply at most one positional alignment representation.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "accepted-mode",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "smart-gap"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "entropy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "gappy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "block-gappy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "gappyout"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "composition-bias"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "heterotachy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpic"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpic-smart-gap"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpic-gappy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpi"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpi-smart-gap"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "kpi-gappy"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "cst"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "mode"
                  },
                  "value": "c3"
                }
              ]
            },
            "doc": "Select an exact spelling accepted by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "mode"
              }
            }
          },
          {
            "key": "accepted-sequence_type",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "nt"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "NT"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "aa"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "AA"
                }
              ]
            },
            "doc": "Select an exact spelling accepted by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sequence_type"
              }
            }
          },
          {
            "key": "accepted-input_format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "fasta"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "clustal"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "maf"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "mauve"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "phylip"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "phylip_sequential"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "phylip_relaxed"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "stockholm"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "input_format"
                  },
                  "value": "ecomp"
                }
              ]
            },
            "doc": "Select an exact spelling accepted by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "input_format"
              }
            }
          },
          {
            "key": "accepted-output_format",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "fasta"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "clustal"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "maf"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "mauve"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "phylip"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "phylip_sequential"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "phylip_relaxed"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "stockholm"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "output_format"
                  },
                  "value": "ecomp"
                }
              ]
            },
            "doc": "Select an exact spelling accepted by the release parser.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "output_format"
              }
            }
          },
          {
            "key": "positive-threads",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Provide a positive integer worker request.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "cst-table",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "auxiliary"
              }
            },
            "doc": "Supply a two-column site table when choosing CST.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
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
                  "value": "cst"
                }
              ]
            }
          },
          {
            "key": "c3-without-codon",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "codon"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "Choose c3 alone to remove every third position.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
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
                  "value": "c3"
                }
              ]
            }
          },
          {
            "key": "accepted-stop_mask",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "stop_mask"
                  },
                  "value": "terminal"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stop_mask"
                  },
                  "value": "internal"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "stop_mask"
                  },
                  "value": "all"
                }
              ]
            },
            "doc": "Select one of the three lowercase values.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "stop_mask"
              }
            }
          },
          {
            "key": "stop-mask-needs-codon",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "codon"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "codon"
                  },
                  "value": true
                }
              ]
            },
            "doc": "Enable codon-aware trimming when requesting stop masking.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "stop_mask"
              }
            }
          },
          {
            "key": "stop-mask-typed-nt",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "nt"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sequence_type"
                  },
                  "value": "NT"
                }
              ]
            },
            "doc": "For masked input with an explicit alphabet, choose a nucleotide spelling.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "stop_mask"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "sequence_type"
                  }
                }
              ]
            }
          },
          {
            "key": "accepted-ambiguity",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "ambiguity"
                  },
                  "value": "missing"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ambiguity"
                  },
                  "value": "fractional"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "ambiguity"
                  },
                  "value": "literal"
                }
              ]
            },
            "doc": "Select a lowercase ambiguity policy from this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ambiguity"
              }
            }
          },
          {
            "key": "distinct-shared-output",
            "severity": "error",
            "assert": {
              "op": "different",
              "refs": [
                {
                  "input": "input_path"
                },
                {
                  "input": "output_path"
                }
              ]
            },
            "doc": "Use distinct input and output names when entering a shared path.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "input_path"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "output_path"
                  }
                }
              ]
            }
          },
          {
            "key": "one-json-option",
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
                          "input": "json_default"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "json_default"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "json_path"
                    }
                  }
                ]
              }
            },
            "doc": "Choose the bare report switch or supply its filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "one-plot-option",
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
                          "input": "plot_default"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "plot_default"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "plot_path"
                    }
                  }
                ]
              }
            },
            "doc": "Choose the bare report switch or supply its filename.",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read upstream help",
            "doc": "Run the native help switch alone through taf-clipkit clipkit. No alignment or stdin is required. Read stdout.",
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
                "doc": "Run the native help switch alone through taf-clipkit clipkit. No alignment or stdin is required. Read stdout.",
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
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read upstream version",
            "doc": "Run the native version switch alone through taf-clipkit clipkit. No alignment or stdin is required. Read stdout.",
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
                "doc": "Run the native version switch alone through taf-clipkit clipkit. No alignment or stdin is required. Read stdout.",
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
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "empty",
            "label": "Read usage from an empty native call",
            "doc": "Run the native command with no input or options. The program prints usage to stderr and returns zero.",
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
                "input": "alignment"
              },
              {
                "input": "input_path"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gaps"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "auxiliary"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "codon"
              },
              {
                "input": "ends_only"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "validate"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the native command with no input or options. The program prints usage to stderr and returns zero.",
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
                "key": "select-empty",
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "alignment"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "input_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "output_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "mode"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sequence_type"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "gaps"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "gap_characters"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "input_format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "output_format"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "auxiliary"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "site_log"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "complement"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "codon"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ends_only"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "threads"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "quiet"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "dry_run"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "validate"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "json_default"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "json_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot_default"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "plot_path"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "stop_mask"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ambiguity"
                        }
                      }
                    }
                  ]
                },
                "doc": "Use a bare invocation: remove the alignment path and any options that would be passed, including --help and --version. This task shows the usage screen for a call with no arguments.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "adaptive",
            "label": "Trim columns with an inferred gap cutoff",
            "doc": "Provide a single aligned file. The default smart-gap computes its cutoff from that file. Alternatively gappyout estimates a split from the observed gap fractions and trims strictly above it. Request a JSON file to read the cutoff actually used.",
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
                "input": "output_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "mode"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a single aligned file. The default smart-gap computes its cutoff from that file. Alternatively gappyout estimates a split from the observed gap fractions and trims strictly above it. Request a JSON file to read the cutoff actually used.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  }
                ]
              },
              {
                "key": "gappyout",
                "doc": "Use the inferred histogram cutoff.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappyout"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  }
                ]
              },
              {
                "key": "ignore-fixed",
                "doc": "Even with quiet, an explicit smart-gap mode warns on stdout that it ignores an explicit gap cutoff.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "smart-gap"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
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
                "key": "select-adaptive",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "mode"
                                }
                              }
                            },
                            {
                              "op": "not",
                              "arg": {
                                "op": "defined",
                                "ref": {
                                  "input": "gaps"
                                }
                              }
                            }
                          ]
                        },
                        {
                          "op": "any",
                          "args": [
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "smart-gap"
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "gappyout"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "fixed",
            "label": "Trim at a fixed unavailable-cell fraction",
            "doc": "Give an alignment and a fraction. With no explicit mode, -g selects gappy. It removes columns at or above the chosen fraction. The toy file at 0.5 keeps 10 of 18 columns. Under the default missing policy, both configured gaps and recognized ambiguities contribute to this fraction.",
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
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "gaps"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an alignment and a fraction. With no explicit mode, -g selects gappy. It removes columns at or above the chosen fraction. The toy file at 0.5 keeps 10 of 18 columns. Under the default missing policy, both configured gaps and recognized ambiguities contribute to this fraction.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "residue-alphabet",
                "doc": "Choose the NT gap alphabet for N-containing markers.",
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
                      "location": "markers.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "NT"
                  }
                ]
              },
              {
                "key": "aa-alphabet",
                "doc": "Choose amino acids to retain N as a residue.",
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
                      "location": "markers.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "aa"
                  }
                ]
              },
              {
                "key": "only-N",
                "doc": "Configure N as the gap marker. The default missing policy also counts recognized ambiguity symbols as unavailable.",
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
                      "location": "markers.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  }
                ]
              },
              {
                "key": "default-unavailable",
                "doc": "Leave the policy unspecified on four rows. With only dash configured as a gap, the two R cells still make AARR half unavailable. Seven of the twelve columns are removed.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "weighted-unavailable",
                "doc": "Use fractional on the same rows. The first column now has effective fraction zero. Two of twelve columns are removed.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  }
                ]
              },
              {
                "key": "infer-alphabet",
                "doc": "Leave both alphabet and gap markers unspecified on ambiguity-auto.fa. The run classifies its mixed nucleotide ambiguity alphabet as nt and removes three of the six columns.",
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
                      "location": "ambiguity-auto.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fixed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                            "input": "gaps"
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
                                  "input": "mode"
                                }
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "mode"
                              },
                              "value": "gappy"
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/default-gappy/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/fractional-gappy/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/nt-inference/result.json"
            ]
          },
          {
            "key": "blocks",
            "label": "Trim contiguous high-gap runs",
            "doc": "Pick block-gappy to remove qualifying columns only where at least two are adjacent. On the example, isolated all-gap columns survive the default 0.9 threshold.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pick block-gappy to remove qualifying columns only where at least two are adjacent. On the example, isolated all-gap columns survive the default 0.9 threshold.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "block-gappy"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-blocks",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "block-gappy"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "informative",
            "label": "Keep parsimony-informative columns",
            "doc": "Informative columns have at least two different non-gap states repeated twice each. In missing and fractional modes, recognized ambiguous cells supply no class votes. Literal counts them as states unless the configured gap set excludes them from voting. Select a suffix to combine site class with a fixed or dynamically inferred gap filter. Completed JSON distinguishes requested and effective workers.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "threads"
              },
              {
                "input": "json_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "threads"
              },
              {
                "input": "json_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Informative columns have at least two different non-gap states repeated twice each. In missing and fractional modes, recognized ambiguous cells supply no class votes. Literal counts them as states unless the configured gap set excludes them from voting. Select a suffix to combine site class with a fixed or dynamically inferred gap filter. Completed JSON distinguishes requested and effective workers.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpi"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  }
                ]
              },
              {
                "key": "kpi-gappy",
                "doc": "kpi-gappy applies the additional gap filter.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpi-gappy"
                  }
                ]
              },
              {
                "key": "kpi-smart-gap",
                "doc": "kpi-smart-gap applies the additional gap filter.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpi-smart-gap"
                  }
                ]
              },
              {
                "key": "at-half",
                "doc": "On the eight-row fixture, an informative column with exactly half gaps is kept by kpi-gappy and removed by kpic-gappy.",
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
                      "location": "boundary.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpi-gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-informative",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpi"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpi-gappy"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpi-smart-gap"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "informative-constant",
            "label": "Keep informative and constant columns",
            "doc": "A retained constant has one non-gap state seen at least twice. In missing and fractional modes, recognized ambiguous cells supply no class votes. Literal counts them as states unless the configured gap set excludes them from voting. Select a suffix to combine site class with a fixed or dynamically inferred gap filter. Completed JSON distinguishes requested and effective workers.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A retained constant has one non-gap state seen at least twice. In missing and fractional modes, recognized ambiguous cells supply no class votes. Literal counts them as states unless the configured gap set excludes them from voting. Select a suffix to combine site class with a fixed or dynamically inferred gap filter. Completed JSON distinguishes requested and effective workers.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic"
                  }
                ]
              },
              {
                "key": "kpic-gappy",
                "doc": "kpic-gappy applies the additional gap filter.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-gappy"
                  }
                ]
              },
              {
                "key": "kpic-smart-gap",
                "doc": "kpic-smart-gap applies the additional gap filter.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-smart-gap"
                  }
                ]
              },
              {
                "key": "at-half",
                "doc": "On the eight-row fixture, an informative column with exactly half gaps is kept by kpi-gappy and removed by kpic-gappy.",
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
                      "location": "boundary.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  }
                ]
              },
              {
                "key": "mixed-case-gaps",
                "doc": "Give N as the gap marker in the eight-row mixed-case fixture. N and n both match. Column 1 is informative and reaches the inclusive 0.5 cutoff, so kpic-gappy removes it.",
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
                      "location": "mixed-case.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-gappy"
                  }
                ]
              },
              {
                "key": "uppercase-gaps",
                "doc": "Uppercase the same eight rows. Column 1 again has fraction 0.5 and is removed by kpic-gappy. Compare both site logs by input position.",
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
                      "location": "upper-case.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-gappy"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-informative-constant",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpic"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpic-gappy"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "kpic-smart-gap"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/mixed-kpic/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/upper-kpic/result.json"
            ]
          },
          {
            "key": "entropy",
            "label": "Trim high-diversity sites",
            "doc": "Score normalized Shannon entropy among non-gap states, scaled by the number of observed states. In the missing policy a column with no analyzable cells is also removed. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Score normalized Shannon entropy among non-gap states, scaled by the number of observed states. In the missing policy a column with no analyzable cells is also removed. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  }
                ]
              },
              {
                "key": "reported-score",
                "doc": "Inspect original column 4. Its entropy rounds to 0.8113. This cutoff includes it in the removal list.",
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
                      "location": "mixed-case.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.8113
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  }
                ]
              },
              {
                "key": "above-reported-score",
                "doc": "Raise the cutoff to 0.81131 with the same input. Original column 4 survives. Read the retained rows and the fourth line of the site log.",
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
                      "location": "mixed-case.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81131
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-entropy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "entropy"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/entropy-equal/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/entropy-above/result.json"
            ]
          },
          {
            "key": "composition-bias",
            "label": "Trim compositionally skewed sites",
            "doc": "Use normalized dominance of non-gap states. A single non-gap state scores one; an all-gap column scores zero. In the missing policy a column with no analyzable cells is also removed. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use normalized dominance of non-gap states. A single non-gap state scores one; an all-gap column scores zero. In the missing policy a column with no analyzable cells is also removed. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "composition-bias"
                  }
                ]
              },
              {
                "key": "lowercase-marker",
                "doc": "Supply lowercase n as the configured gap. The case-folded lookup also matches N. Compare the fourth column of the per-site log and the HTML ambiguity and configured-gap tracks.",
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
                      "location": "mixed-case.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "n"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.25
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "composition-bias"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-composition-bias",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "composition-bias"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/lower-gap-bias/result.json"
            ]
          },
          {
            "key": "heterotachy",
            "label": "Trim variation among tree clades",
            "doc": "Build a guide tree internally from the alignment and compare normalized entropies across its internal clades. No input tree is requested. In the missing policy a column with no analyzable cells is also removed. An alignment of identical rows can fail during midpoint rooting. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Build a guide tree internally from the alignment and compare normalized entropies across its internal clades. No input tree is requested. In the missing policy a column with no analyzable cells is also removed. An alignment of identical rows can fail during midpoint rooting. Sites scoring at or above the cutoff are removed. The default score cutoff is 0.8. Inspect the retained rows and site decisions.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "heterotachy"
                  }
                ]
              },
              {
                "key": "no-analyzable-cells",
                "doc": "Use a cutoff of 1.1 on the diverse four-row input. In missing mode, three columns with no analyzable cells are removed even at this high cutoff.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "heterotachy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "missing"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-heterotachy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "heterotachy"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-06/diverse-tree-missing/result.json"
            ]
          },
          {
            "key": "site-list",
            "label": "Remove specified input columns",
            "doc": "Use a tab-separated 1-based trim list. With any trim rows, those rows define the entire removal list. The keep row at 9 does not confine other kept columns.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "auxiliary"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "auxiliary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a tab-separated 1-based trim list. With any trim rows, those rows define the entire removal list. The keep row at 9 does not confine other kept columns.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cst"
                  },
                  {
                    "ref": {
                      "input": "auxiliary"
                    },
                    "value": {
                      "class": "File",
                      "location": "trim.tsv"
                    }
                  }
                ]
              },
              {
                "key": "duplicates",
                "doc": "For a diagnostic comparison, duplicate a trim row. JSON counts distinct removals, whereas the complement and HTML can count it twice.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cst"
                  },
                  {
                    "ref": {
                      "input": "auxiliary"
                    },
                    "value": {
                      "class": "File",
                      "location": "duplicate.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "mask-then-read-sites",
                "doc": "Use the one-line table naming original column 4 and enable triplet expansion. Sites 4, 5 and 6 are trimmed from the masked rows. The JSON still reports six masked row occurrences.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cst"
                  },
                  {
                    "ref": {
                      "input": "auxiliary"
                    },
                    "value": {
                      "class": "File",
                      "location": "mask-sites.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-site-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "cst"
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "auxiliary"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "removed",
              "run-report",
              "trim-plot",
              "site-decisions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-01/cst-all/result.json"
            ]
          },
          {
            "key": "keep-list",
            "label": "Retain only listed columns",
            "doc": "Give only keep rows. With columns 3 and 10 named, each output row contains those two original positions.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "auxiliary"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "auxiliary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give only keep rows. With columns 3 and 10 named, each output row contains those two original positions.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cst"
                  },
                  {
                    "ref": {
                      "input": "auxiliary"
                    },
                    "value": {
                      "class": "File",
                      "location": "keep.tsv"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-keep-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "eq",
                          "ref": {
                            "input": "mode"
                          },
                          "value": "cst"
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "auxiliary"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "removed",
              "run-report",
              "trim-plot",
              "site-decisions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "third",
            "label": "Remove each third alignment column",
            "doc": "Use c3 alone on an alignment beginning in the intended reading frame. The packaged help example also specifies -co; this release prints an incompatibility and exits zero with no result for that combination.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use c3 alone on an alignment beginning in the intended reading frame. The packaged help example also specifies -co; this release prints an incompatibility and exits zero with no result for that combination.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "c3"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-third",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "c3"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "codons",
            "label": "Expand selected sites to full triplets",
            "doc": "Use codon expansion with a gap or site-selection method. The final partial triplet ends at the sequence boundary. With both --codon and --ends_only, the computed mask follows codon expansion.",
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
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "codon"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "ends_only"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "codon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use codon expansion with a gap or site-selection method. The final partial triplet ends at the sequence boundary. With both --codon and --ends_only, the computed mask follows codon expansion.",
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
                      "location": "short.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Compare the same input with the end filter also set.",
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
                      "location": "short.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ends_only"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-codons",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                            "input": "codon"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "codon"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "ends",
            "label": "Remove only terminal qualifying runs",
            "doc": "Keep qualifying internal blocks. On the 18-column example, only 1, 2, 17 and 18 are removed at 0.5. For CST the explicit list bypasses this option. If every column qualifies, overlapping end runs can double the HTML and complement counts.",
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
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "ends_only"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "ends_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep qualifying internal blocks. On the 18-column example, only 1, 2, 17 and 18 are removed at 0.5. For CST the explicit list bypasses this option. If every column qualifies, overlapping end runs can double the HTML and complement counts.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "ends_only"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ends",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "ends_only"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "ends_only"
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
                                  "input": "codon"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "codon"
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
                                  "input": "mode"
                                }
                              },
                              {
                                "op": "eq",
                                "ref": {
                                  "input": "mode"
                                },
                                "value": "cst"
                              }
                            ]
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "archive",
            "label": "Write or read an ECOMP archive",
            "doc": "Use an explicit output format and target filename for conversion. Trimming still runs. The first example writes a new binary ECOMP archive after c3. For the second, prepare that archive and write FASTA with a cutoff above every gap fraction to preserve its twelve columns.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "output_format"
              },
              {
                "input": "input_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "output_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an explicit output format and target filename for conversion. Trimming still runs. The first example writes a new binary ECOMP archive after c3. For the second, prepare that archive and write FASTA with a cutoff above every gap fraction to preserve its twelve columns.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "archive.ecomp"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "c3"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "ecomp"
                  }
                ]
              },
              {
                "key": "to-fasta",
                "doc": "Decode the archive explicitly; compare its rows and identifiers with the source.",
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
                      "location": "archive.ecomp"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "input_format"
                    },
                    "value": "ecomp"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "fasta"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-archive",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "eq",
                          "ref": {
                            "input": "input_format"
                          },
                          "value": "ecomp"
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "output_format"
                          },
                          "value": "ecomp"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "formats",
            "label": "Choose an input and output format",
            "doc": "Select the reader or writer explicitly. FASTA, Clustal, strict PHYLIP, Stockholm and ECOMP round-tripped toy identifiers. MAF and Mauve readers can lose FASTA labels. The two underscore PHYLIP spellings work for writing here but fail as explicit readers. Auto-detecting relaxed PHYLIP can silently reinterpret label characters as sequence or lose columns. The 18-column long-label relaxed fixture was reported as having 23 original columns. Compare row names and widths with the original file.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the reader or writer explicitly. FASTA, Clustal, strict PHYLIP, Stockholm and ECOMP round-tripped toy identifiers. MAF and Mauve readers can lose FASTA labels. The two underscore PHYLIP spellings work for writing here but fail as explicit readers. Auto-detecting relaxed PHYLIP can silently reinterpret label characters as sequence or lose columns. The 18-column long-label relaxed fixture was reported as having 23 original columns. Compare row names and widths with the original file.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "trimmed.sto"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "c3"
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
                    "value": "stockholm"
                  }
                ]
              },
              {
                "key": "strict-phylip",
                "doc": "Read a strict fixed-width PHYLIP fixture and write FASTA.",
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
                      "location": "strict.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "c3"
                  },
                  {
                    "ref": {
                      "input": "input_format"
                    },
                    "value": "phylip"
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "fasta"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-formats",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "output_format"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "inspect",
            "label": "Write column-level evidence for a real run",
            "doc": "Request the complement, per-site table, JSON and HTML along with a retained alignment. For the 18-column toy file at half gaps, compare 10 retained columns against 8 removed. Log column 1 is embedded HTML index 0.",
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
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "mode"
              },
              {
                "input": "auxiliary"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request the complement, per-site table, JSON and HTML along with a retained alignment. For the 18-column toy file at half gaps, compare 10 retained columns against 8 removed. Log column 1 is embedded HTML index 0.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "all-trim",
                "doc": "Use the empty CST list with the 18-column toy input. The retained FASTA contains four identifiers and zero-width rows, the complement contains all 18 columns, and the site log has 18 trim decisions.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "cst"
                  },
                  {
                    "ref": {
                      "input": "auxiliary"
                    },
                    "value": {
                      "class": "File",
                      "location": "empty.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-inspect",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "site_log"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "site_log"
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
                                "input": "complement"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "complement"
                              },
                              "value": true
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
                                    "input": "json_default"
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "json_default"
                                  },
                                  "value": true
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "json_path"
                              }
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
                                    "input": "plot_default"
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "plot_default"
                                  },
                                  "value": true
                                }
                              ]
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "plot_path"
                              }
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "site-decisions",
              "removed",
              "run-report",
              "trim-plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-02/cst-empty/result.json"
            ]
          },
          {
            "key": "working-copy",
            "label": "Write default filenames beside a writable input",
            "doc": "Put one private writable source.input file in the job working directory. Leave output_path omitted. Its sibling source.input.clipkit contains the alignment; here the bare report switches add .report.json and .trim_report.html.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "input_path"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "output_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "alignment"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "input_path"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Put one private writable source.input file in the job working directory. Leave output_path omitted. Its sibling source.input.clipkit contains the alignment; here the bare report switches add .report.json and .trim_report.html.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "input_path"
                    },
                    "value": "source.input"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_default"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_default"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-working-copy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                            "input": "input_path"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "output_path"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "site-decisions",
              "removed",
              "run-report",
              "trim-plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "preview",
            "label": "Compute statistics and reports without writing alignments",
            "doc": "Run a dry calculation in a fresh working directory. It writes requested JSON and HTML while skipping retained, complement and site-log writes, even if routine stdout says no output files were written.",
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
                "input": "output_path"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "gaps"
              },
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "site_log"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run a dry calculation in a fresh working directory. It writes requested JSON and HTML while skipping retained, complement and site-log writes, even if routine stdout says no output files were written.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "mask-preview",
                "doc": "Compute the preview with masking enabled. The JSON counts six row occurrences. The HTML records nine removed column positions. This dry run writes the two reports.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "large-case-count",
                "doc": "Preview the 256 rows of 4,097 columns with a configured N. Both this mixed-case file and its uppercase copy lose 1,365 columns under kpic-gappy. The JSON counts distinct removed columns.",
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
                      "location": "large-mixed.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "kpic-gappy"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "policy-preview",
                "doc": "Preview the four-row nucleotide file with missing. The JSON reports seven removed columns and the HTML shows the affected positions. A dry run skips the alignment and site table.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "missing"
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-preview",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                            "input": "dry_run"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "dry_run"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-report",
              "trim-plot",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-01/dry-all/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-04/large-mixed-kpic/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/dry-missing/result.json"
            ]
          },
          {
            "key": "validate",
            "label": "Validate an alignment or custom site list",
            "doc": "Read the alignment and settings. Validation optionally writes only a JSON report with status validated. It skips mask computation and HTML generation; if dry_run is also selected validation wins.",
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
                "input": "output_path"
              },
              {
                "input": "validate"
              },
              {
                "input": "json_path"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "dry_run"
              },
              {
                "input": "gaps"
              },
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "validate"
              },
              {
                "input": "json_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the alignment and settings. Validation optionally writes only a JSON report with status validated. It skips mask computation and HTML generation; if dry_run is also selected validation wins.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  }
                ]
              },
              {
                "key": "both",
                "doc": "With both flags the JSON reports validated and dry_run false.",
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
                      "location": "toy.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dry_run"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "mask-settings",
                "doc": "Validate the same five rows and masking settings. The validated JSON reports the requested mode and zero occurrences because it skips masking.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "gap-settings",
                "doc": "Validate gap-set.fa with N as the gap character. The validated JSON lists N. A real masked calculation on these rows records both N and dash.",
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
                      "location": "gap-set.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "policy-settings",
                "doc": "Validate the four-row nucleotide file with fractional selected. The JSON records the policy and validated status. The computation and requested plot are skipped.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "empty-width",
                "doc": "Validate two identifiers with zero-width rows. A validated JSON and the selected policy can be returned for this input. A normal calculation and a dry run both fail while computing statistics.",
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
                      "location": "empty-width.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "validate"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-validate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "validate"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "validate"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "run-report",
              "file-effects"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-01/validate-all/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-03/validate-gap-set/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/validate-fractional/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-06/empty-width-validate/result.json"
            ]
          },
          {
            "key": "mask-stops",
            "label": "Mask selected triplets before trimming the alignment",
            "doc": "Choose a positional class for each alignment row. A terminal stop can precede trailing incomplete triplets. Compare the unchanged input rows with the HTML preview to see which cells became gaps. Read occurrence counts in JSON separately from the number of removed alignment columns. On the five-row fixture, all masks six occurrences and nine of the fifteen columns are then trimmed.",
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
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "codon"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "mode"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "gaps"
              },
              {
                "input": "codon"
              },
              {
                "input": "complement"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "stop_mask"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a positional class for each alignment row. A terminal stop can precede trailing incomplete triplets. Compare the unchanged input rows with the HTML preview to see which cells became gaps. Read occurrence counts in JSON separately from the number of removed alignment columns. On the five-row fixture, all masks six occurrences and nine of the fifteen columns are then trimmed.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  }
                ]
              },
              {
                "key": "terminal",
                "doc": "On the same input, mask three terminal occurrences and retain nine of fifteen columns.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "terminal"
                  }
                ]
              },
              {
                "key": "internal",
                "doc": "Mask the three internal occurrences. Row-specific terminal stops survive this masking step.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "internal"
                  }
                ]
              },
              {
                "key": "keep-width",
                "doc": "Keep the full fifteen-column width at a cutoff of 1.1. All six matching occurrences become dashes. Read the retained alignment, per-site log, JSON and preview.",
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
                      "location": "stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "custom-gaps",
                "doc": "Inspect the nine-column gap-set.fa alignment using N as the supplied gap character. The completed report includes the added dash. Three masked occurrences leave three retained columns.",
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
                      "location": "gap-set.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "N"
                  },
                  {
                    "ref": {
                      "input": "complement"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  }
                ]
              },
              {
                "key": "zero-occurrences",
                "doc": "Read the JSON and FASTA for the three-triplet no-stops.fa fixture. The mode is all and the masked and removed counts are zero.",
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
                      "location": "no-stops.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "codon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stop_mask"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-mask-stops",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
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
                          "op": "all",
                          "args": [
                            {
                              "op": "defined",
                              "ref": {
                                "input": "codon"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "codon"
                              },
                              "value": true
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "stop_mask"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "site-decisions",
              "removed",
              "run-report",
              "trim-plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-03/keep-all/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-01/gap-set/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-03/no-matches/result.json"
            ]
          },
          {
            "key": "ambiguity-policy",
            "label": "Choose how uncertain alignment cells contribute to a column",
            "doc": "Compare the three policies on the same four labelled rows. Leave the alphabet and gap set fixed. At original column 1, AARR, missing excludes the two uncertain cells and gives zero entropy. The per-site log reports effective unavailability. Read the HTML payload at index 0 to inspect the contributing fractions and the computed entropy.",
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
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "gaps"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "ambiguity"
              },
              {
                "input": "input_format"
              },
              {
                "input": "output_format"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "complement"
              },
              {
                "input": "json_default"
              },
              {
                "input": "plot_default"
              },
              {
                "input": "codon"
              },
              {
                "input": "stop_mask"
              },
              {
                "input": "input_path"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              },
              {
                "input": "validate"
              },
              {
                "input": "dry_run"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output_path"
              },
              {
                "input": "mode"
              },
              {
                "input": "gaps"
              },
              {
                "input": "sequence_type"
              },
              {
                "input": "gap_characters"
              },
              {
                "input": "site_log"
              },
              {
                "input": "json_path"
              },
              {
                "input": "plot_path"
              },
              {
                "input": "ambiguity"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare the three policies on the same four labelled rows. Leave the alphabet and gap set fixed. At original column 1, AARR, missing excludes the two uncertain cells and gives zero entropy. The per-site log reports effective unavailability. Read the HTML payload at index 0 to inspect the contributing fractions and the computed entropy.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "missing"
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Equal contributions at AARR give entropy 0.8113, so this cutoff removes the original column.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  }
                ]
              },
              {
                "key": "literal",
                "doc": "Count R as one distinct state. AARR has two A and two R and its normalized entropy is one.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "literal"
                  }
                ]
              },
              {
                "key": "configured-before-weighting",
                "doc": "Use r as the configured gap. At original column 1, the two R cells count toward both the descriptive gap and ambiguity fractions. Their combined effective unavailability is 0.5, and this column is removed.",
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
                      "location": "ambiguity-nt.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "gappy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "r"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  }
                ]
              },
              {
                "key": "protein-weights",
                "doc": "Select the amino-acid alphabet for the four-row protein fixture. With fractional weighting the first column DDBB has normalized entropy 0.8113. Eight of nine columns reach the entropy cutoff.",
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
                      "location": "ambiguity-aa.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "aa"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  }
                ]
              },
              {
                "key": "rna-weights",
                "doc": "Use nt for the U-containing RNA fixture. Its first column YYUU yields normalized entropy 0.8113 under fractional weighting. Inspect the retained column and the original site log.",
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
                      "location": "ambiguity-rna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_path"
                    },
                    "value": "out.fa"
                  },
                  {
                    "ref": {
                      "input": "site_log"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "json_path"
                    },
                    "value": "report.json"
                  },
                  {
                    "ref": {
                      "input": "plot_path"
                    },
                    "value": "plot.html"
                  },
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "entropy"
                  },
                  {
                    "ref": {
                      "input": "sequence_type"
                    },
                    "value": "nt"
                  },
                  {
                    "ref": {
                      "input": "gap_characters"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gaps"
                    },
                    "value": 0.81
                  },
                  {
                    "ref": {
                      "input": "ambiguity"
                    },
                    "value": "fractional"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ambiguity-policy",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "any",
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
                            "input": "input_path"
                          }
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
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "validate"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "validate"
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
                              "input": "dry_run"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "dry_run"
                            },
                            "value": true
                          }
                        ]
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ambiguity"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
                  "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "retained",
              "file-effects",
              "site-decisions",
              "run-report",
              "trim-plot"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/overlap-fractional/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/aa-fractional/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-05/rna-fractional/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help, version, routine progress, metrics and several early diagnostics use stdout. A native call with no arguments writes usage to stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argparse failures and unhandled exceptions use stderr. Some invalid settings print to stdout and return zero. Confirm the expected files in a clean directory.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ]
          },
          {
            "key": "retained",
            "label": "Matching retained alignments",
            "doc": "A normal run writes the selected columns in original row order to the named file or <input>.clipkit. The suffix does not select the encoding. Compare each row to its source. Validation and dry runs skip this write. With stop masking enabled, affected triplets in retained rows contain dashes.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "output": "aligned_files"
          },
          {
            "key": "removed",
            "label": "Removed-column alignments",
            "doc": "With --complementary a real run writes <output>.complement from the original columns selected for removal. Repeated CST positions can repeat columns in this file; the retained alignment removes each distinct position once. Stop masking also affects rows in the complement. When no column is removed, a complement request can fail after writing the retained alignment.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "output": "removed_files"
          },
          {
            "key": "site-decisions",
            "label": "Original-column logs",
            "doc": "The four whitespace-separated columns are original 1-based position, keep/trim decision, site class and effective unavailable fraction. A valid all-trim run writes one log row per input position. An input error can still leave an empty log. Under stop masking, the positions still refer to the input coordinate system and the gap fractions reflect the masked rows.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "output": "log_files"
          },
          {
            "key": "run-report",
            "label": "Run reports",
            "doc": "Open the exact JSON requested. A completed run counts original columns, retained columns, distinct removed columns and percentage rounded to three decimals. The status is also completed for dry runs, with dry_run true. Validation has status validated and no stats. ambiguity_handling records the selected policy. Individual column fractions appear in the HTML payload. stop_codon_masking counts per-row occurrences. On a validation-only run the requested mode is present with zero counts.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "output": "json_files"
          },
          {
            "key": "trim-plot",
            "label": "Trim reports",
            "doc": "Open the requested HTML. Embedded trimmed_positions are zero-based; the preview covers at most 25 rows and 240 columns. Duplicate CST positions and overlapping end runs can inflate the plot and complement. Use output row lengths and the per-site log for distinct removals. site_gappyness reports the effective unavailable fraction. Compare site_gap_fraction, site_ambiguity and site_resolved_fraction at the same zero-based index. The tracks can overlap. The embedded preview and gap track use the masked rows. Use the original alignment to recover the characters at those coordinates.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
            ],
            "output": "html_files"
          },
          {
            "key": "file-effects",
            "label": "Output paths and existing data",
            "doc": "The runner collects matching filenames in its work directory and one level below, including any older matching files there. Choose distinct fresh output/report names in writable directories. A bare report flag adds .report.json or .trim_report.html to the complete output name; external, hidden or differently suffixed paths may need manual retrieval.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/parser.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/args_processing.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/clipkit.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-02b/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/stop_codons.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/msa.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-01/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-03/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/ambiguity.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/source/image/clipkit/plot_report.py",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-05/result.json",
              "../../../../../../logs/bio/tools/clipkit/2.14.0-r1/rev-1/native-check-06/result.json"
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
    }
  ]
}
